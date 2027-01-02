import Foundation

/// One folder that the scan could not read.
struct SkippedFolder: Identifiable, Hashable, Codable, Sendable {
    let path: String
    /// True if the privacy rules of macOS closed the folder. Full Disk Access opens most of
    /// these. Any other folder belongs to the system or to another user (ADR-0022).
    let isPrivacyBlock: Bool
    var id: String { path }

    init(path: String, reason: NSError) {
        self.path = path
        let cause = reason.userInfo[NSUnderlyingErrorKey] as? NSError
        isPrivacyBlock = cause?.domain == NSPOSIXErrorDomain && cause?.code == Int(EPERM)
    }
}

/// Thread-safe running totals the UI polls while a scan is in progress.
final class ScanProgress: @unchecked Sendable {
    private let lock = NSLock()
    private var files = 0
    private var bytes: Int64 = 0
    private var current = ""
    private var skipped = 0
    private var excludedItems = 0
    private var skippedFolders: [SkippedFolder] = []
    private var counter = ScanStatistics.Counter()
    /// The start of the scan, which sets the age of each file.
    let startedAt = Date.now
    /// The list stops here. The count goes on.
    static let skippedLimit = 5_000

    /// Adds the files of one folder. `entries` go into the statistics.
    func record(files: Int, bytes: Int64, current: String, entries: [ScanStatistics.Entry] = []) {
        lock.lock(); defer { lock.unlock() }
        self.files += files
        self.bytes += bytes
        self.current = current
        for entry in entries { counter.add(entry) }
    }

    var statistics: ScanStatistics {
        lock.lock(); defer { lock.unlock() }
        return counter.statistics
    }

    /// Counts one folder that refused a read, and keeps its path.
    func recordSkipped(_ folder: SkippedFolder) {
        lock.lock(); defer { lock.unlock() }
        skipped += 1
        if skippedFolders.count < Self.skippedLimit { skippedFolders.append(folder) }
    }

    /// Counts the items that the rules of the user leave out.
    func recordExcluded(_ count: Int) {
        lock.lock(); defer { lock.unlock() }
        excludedItems += count
    }

    var excluded: Int {
        lock.lock(); defer { lock.unlock() }
        return excludedItems
    }

    var skippedList: [SkippedFolder] {
        lock.lock(); defer { lock.unlock() }
        return skippedFolders
    }

    var snapshot: (files: Int, bytes: Int64, current: String, skipped: Int) {
        lock.lock(); defer { lock.unlock() }
        return (files, bytes, current, skipped)
    }
}

/// Remembers the files with more than one name (hard links) that a scan has met.
/// The scan reads folders in parallel, so a lock guards the set.
private final class HardLinks: @unchecked Sendable {
    /// A file number is unique on one volume only. A scan of "/" covers two.
    private struct FileID: Hashable {
        let device: dev_t
        let number: ino_t
    }

    private let lock = NSLock()
    private var seen = Set<FileID>()

    /// True if the scan already met this file under another name.
    func isRepeat(_ url: URL) -> Bool {
        var info = stat()
        guard lstat(url.path, &info) == 0 else { return false }
        lock.lock(); defer { lock.unlock() }
        return !seen.insert(FileID(device: info.st_dev, number: info.st_ino)).inserted
    }
}

/// Walks a directory tree measuring *allocated* size (what the disk actually
/// uses, so sparse and APFS-compressed files are reported honestly).
///
/// - Top two levels run in parallel via a task group; deeper levels are
///   synchronous to avoid task overhead on millions of small folders.
/// - Never crosses into other mounted volumes (skips /System/Volumes/*,
///   /Volumes/*, /dev) so a scan of "/" isn't double counted.
/// - A second name of the top folder is skipped, so a scan of "/" leaves out /.nofollow.
/// - Symbolic links are skipped.
/// - The first name of a hard-linked file carries its size. Other names have size 0.
/// - An item that the user excludes is skipped, except inside a bundle (ADR-0037).
/// - A folder that refuses a read has size 0, and `ScanProgress` counts it.
struct DiskScanner: Sendable {
    let options: ScanOptions
    let progress: ScanProgress
    private var hardLinks = HardLinks()

    init(options: ScanOptions, progress: ScanProgress) {
        self.options = options
        self.progress = progress
    }

    typealias Partial = (node: FileNode, largest: [LargeFile])

    private static let keys: [URLResourceKey] = [
        .isDirectoryKey, .isSymbolicLinkKey, .isPackageKey, .isVolumeKey,
        .totalFileAllocatedSizeKey, .fileAllocatedSizeKey, .contentModificationDateKey,
        .linkCountKey,
    ]
    private static let keySet = Set(keys)

    /// True if both paths lead to one folder. macOS lists the whole startup disk again as
    /// /.nofollow, and only the file number tells (ADR-0018). Without the slash at the end,
    /// lstat gives /.nofollow a number of its own.
    static func isSameFolder(_ a: URL, _ b: URL) -> Bool {
        var first = stat(), second = stat()
        guard lstat(a.path + "/", &first) == 0, lstat(b.path + "/", &second) == 0 else { return false }
        return first.st_dev == second.st_dev && first.st_ino == second.st_ino
    }

    func scan(root: URL) async -> Partial {
        let modified = try? root.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate
        // Each scan starts with an empty register, so a second scan counts afresh.
        var scanner = self
        scanner.hardLinks = HardLinks()
        return await scanner.scanDirectoryAsync(root, modified: modified, depth: 0)
    }

    /// Collects the items of one folder. It folds the smallest items as it goes, because
    /// a folder can hold thousands of folders, each with its own tree (ADR-0019).
    private struct Collector {
        let options: ScanOptions
        private(set) var size: Int64 = 0
        private(set) var itemCount = 0
        /// Files outside packages, for the live counts.
        private(set) var files = 0
        private(set) var fileBytes: Int64 = 0
        /// Files and bundles for the statistics.
        private(set) var entries: [ScanStatistics.Entry] = []
        private let now: Date

        private var kept: [FileNode] = []
        private var large: [LargeFile] = []
        private var folded = (count: 0, size: Int64(0), items: 0, lastChange: Date?.none)

        init(options: ScanOptions, now: Date) {
            self.options = options
            self.now = now
        }

        mutating func add(_ part: Partial) {
            let node = part.node
            size += node.size
            itemCount += node.itemCount
            if !node.isDirectory, !node.isPackage {
                files += 1
                fileBytes += node.size
            }
            if !node.isDirectory {
                entries.append(ScanStatistics.Entry(name: node.name, bytes: node.size,
                                                    modified: node.lastChange ?? node.modified, now: now))
            }
            kept.append(node)
            large += part.largest
            // The slack keeps the sorts rare.
            if kept.count > 2 * options.childLimit + 100 { foldSmallest() }
            if large.count > 2 * options.largestFilesLimit + 100 { trimLarge() }
        }

        private mutating func foldSmallest() {
            kept.sort { $0.size > $1.size }
            guard kept.count > options.childLimit else { return }
            for node in kept[options.childLimit...] {
                folded.count += 1
                folded.size += node.size
                folded.items += max(1, node.itemCount)
                folded.lastChange = FileNode.later(folded.lastChange, node.lastChange)
            }
            kept = Array(kept.prefix(options.childLimit))
        }

        private mutating func trimLarge() {
            large = Array(large.sorted { $0.size > $1.size }.prefix(options.largestFilesLimit))
        }

        /// The folder with its largest children, and one aggregate entry for the rest.
        mutating func finish(_ url: URL, modified: Date?) -> Partial {
            foldSmallest()
            trimLarge()
            var children = kept
            if folded.count > 0 {
                children.append(FileNode(url: url.appendingPathComponent(".spacious-aggregate", isDirectory: false),
                                         name: "\(folded.count.formatted()) smaller items",
                                         isDirectory: false, isAggregate: true, modified: nil,
                                         lastChange: folded.lastChange,
                                         size: folded.size, itemCount: folded.items))
            }
            let node = FileNode(url: url, isDirectory: true, modified: modified,
                                size: size, itemCount: itemCount, children: children)
            return (node, large)
        }
    }

    // MARK: - Directory walking

    private func scanDirectoryAsync(_ url: URL, modified: Date?, depth: Int) async -> Partial {
        guard depth < 2 else { return scanDirectorySync(url, modified: modified) }
        var parts = Collector(options: options, now: progress.startedAt)
        var folders: [Entry] = []

        for child in contents(of: url) {
            switch child.kind {
            case .file: parts.add(fileEntry(child, in: url))
            case .package: parts.add(packageEntry(child, in: url))
            case .folder where depth == 0 && Self.isSameFolder(child.url(in: url), url): continue
            case .folder: folders.append(child)
            }
        }
        progress.record(files: parts.files, bytes: parts.fileBytes, current: url.path, entries: parts.entries)

        await withTaskGroup(of: Partial.self) { group in
            for child in folders {
                group.addTask { await scanDirectoryAsync(child.url(in: url), modified: child.modified, depth: depth + 1) }
            }
            for await result in group { parts.add(result) }
        }
        return parts.finish(url, modified: modified)
    }

    /// Each folder has its own pool. Without it, the temporary objects of a whole branch
    /// stay in memory until the branch ends.
    private func scanDirectorySync(_ url: URL, modified: Date?, inBundle: Bool = false) -> Partial {
        autoreleasepool { scanFolder(url, modified: modified, inBundle: inBundle) }
    }

    /// The statistics count a bundle once, so they leave out the files inside it.
    private func scanFolder(_ url: URL, modified: Date?, inBundle: Bool) -> Partial {
        var parts = Collector(options: options, now: progress.startedAt)
        var folders: [Entry] = []
        for child in contents(of: url, inBundle: inBundle) {
            if Task.isCancelled { break }
            switch child.kind {
            case .file: parts.add(fileEntry(child, in: url))
            case .package: parts.add(packageEntry(child, in: url))
            case .folder: folders.append(child)
            }
        }
        progress.record(files: parts.files, bytes: parts.fileBytes, current: url.path,
                        entries: inBundle ? [] : parts.entries)
        for child in folders {
            if Task.isCancelled { break }
            parts.add(scanDirectorySync(child.url(in: url), modified: child.modified, inBundle: inBundle))
        }
        return parts.finish(url, modified: modified)
    }

    // MARK: - Helpers

    private enum Kind { case file, folder, package }

    /// What the scan keeps of one item in a folder. The URLs that FileManager returns
    /// hold every value they read, so they don't outlive `contents(of:)` (ADR-0019).
    private struct Entry {
        let name: String
        let kind: Kind
        let size: Int64
        let modified: Date?
        let hasOtherNames: Bool

        func url(in folder: URL) -> URL {
            folder.appendingPathComponent(name, isDirectory: kind != .file)
        }
    }

    /// Returns nil for an item that the scan skips.
    private func entry(_ url: URL) -> Entry? {
        guard let v = try? url.resourceValues(forKeys: Self.keySet), let kind = classify(v) else { return nil }
        var name = url.lastPathComponent
        name.makeContiguousUTF8()
        return Entry(name: name, kind: kind,
                     size: Int64(v.totalFileAllocatedSize ?? v.fileAllocatedSize ?? 0),
                     modified: v.contentModificationDate, hasOtherNames: (v.linkCount ?? 1) > 1)
    }

    private func classify(_ v: URLResourceValues) -> Kind? {
        if v.isSymbolicLink == true || v.isVolume == true { return nil }
        guard v.isDirectory == true else { return .file }
        return (options.packagesAsFiles && v.isPackage == true) ? .package : .folder
    }

    private func contents(of url: URL, inBundle: Bool = false) -> [Entry] {
        var opts: FileManager.DirectoryEnumerationOptions = []
        if !options.includeHidden { opts.insert(.skipsHiddenFiles) }
        do {
            return try autoreleasepool {
                let urls = try FileManager.default.contentsOfDirectory(
                    at: url, includingPropertiesForKeys: Self.keys, options: opts)
                guard !inBundle, !options.exclusions.isEmpty else { return urls.compactMap(entry) }
                let folder = url.path
                let wanted = urls.filter { !options.exclusions.skips($0.lastPathComponent, in: folder) }
                if wanted.count < urls.count { progress.recordExcluded(urls.count - wanted.count) }
                return wanted.compactMap(entry)
            }
        } catch {
            // A folder that vanished during the scan holds nothing to count.
            let reason = error as NSError
            let vanished = reason.domain == NSCocoaErrorDomain && reason.code == NSFileReadNoSuchFileError
            if !vanished { progress.recordSkipped(SkippedFolder(path: url.path, reason: reason)) }
            return []
        }
    }

    private func fileEntry(_ file: Entry, in folder: URL) -> Partial {
        let url = file.url(in: folder)
        let isRepeat = file.hasOtherNames && hardLinks.isRepeat(url)
        let size = isRepeat ? 0 : file.size
        let node = FileNode(in: folder, name: file.name, modified: file.modified, size: size, itemCount: 1)
        return (node, isRepeat ? [] : [LargeFile(url: url, size: size, modified: file.modified, isPackage: false)])
    }

    /// Bundles such as .app or .photoslibrary are measured fully but shown as
    /// a single item, which is how Finder presents them.
    private func packageEntry(_ package: Entry, in folder: URL) -> Partial {
        let url = package.url(in: folder)
        let inner = scanDirectorySync(url, modified: package.modified, inBundle: true)
        let node = FileNode(in: folder, name: package.name, isPackage: true,
                            modified: package.modified, lastChange: inner.node.lastChange,
                            size: inner.node.size, itemCount: inner.node.itemCount)
        return (node, [LargeFile(url: url, size: node.size, modified: node.modified, isPackage: true)])
    }
}

import Foundation

/// Thread-safe running totals the UI polls while a scan is in progress.
final class ScanProgress: @unchecked Sendable {
    private let lock = NSLock()
    private var files = 0
    private var bytes: Int64 = 0
    private var current = ""
    private var skipped = 0

    func record(files: Int, bytes: Int64, current: String) {
        lock.lock(); defer { lock.unlock() }
        self.files += files
        self.bytes += bytes
        self.current = current
    }

    /// Counts one folder that refused a read.
    func recordSkippedFolder() {
        lock.lock(); defer { lock.unlock() }
        skipped += 1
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
    /// /.nofollow, and only the file number tells (ADR-0018).
    static func isSameFolder(_ a: URL, _ b: URL) -> Bool {
        var first = stat(), second = stat()
        guard lstat(a.path, &first) == 0, lstat(b.path, &second) == 0 else { return false }
        return first.st_dev == second.st_dev && first.st_ino == second.st_ino
    }

    func scan(root: URL) async -> Partial {
        let values = try? root.resourceValues(forKeys: Self.keySet)
        // Each scan starts with an empty register, so a second scan counts afresh.
        var scanner = self
        scanner.hardLinks = HardLinks()
        return await scanner.scanDirectoryAsync(root, values: values, depth: 0)
    }

    // MARK: - Directory walking

    private func scanDirectoryAsync(_ url: URL, values: URLResourceValues?, depth: Int) async -> Partial {
        guard depth < 2 else { return scanDirectorySync(url, values: values) }
        let entries = contents(of: url)
        var leaves: [Partial] = []
        var folders: [(URL, URLResourceValues?)] = []

        for (child, v) in entries {
            switch classify(v) {
            case .skip: continue
            case .file: leaves.append(fileEntry(child, values: v))
            case .package: leaves.append(packageEntry(child, values: v))
            case .folder where depth == 0 && Self.isSameFolder(child, url): continue
            case .folder: folders.append((child, v))
            }
        }
        report(leaves, at: url)

        let nested = await withTaskGroup(of: Partial.self) { group in
            for (child, v) in folders {
                group.addTask { await scanDirectoryAsync(child, values: v, depth: depth + 1) }
            }
            var results: [Partial] = []
            for await result in group { results.append(result) }
            return results
        }
        return assemble(url, values: values, parts: leaves + nested)
    }

    private func scanDirectorySync(_ url: URL, values: URLResourceValues?) -> Partial {
        var parts: [Partial] = []
        var leaves: [Partial] = []
        for (child, v) in contents(of: url) {
            if Task.isCancelled { break }
            switch classify(v) {
            case .skip: continue
            case .file: leaves.append(fileEntry(child, values: v))
            case .package: leaves.append(packageEntry(child, values: v))
            case .folder: parts.append(scanDirectorySync(child, values: v))
            }
        }
        report(leaves, at: url)
        return assemble(url, values: values, parts: leaves + parts)
    }

    // MARK: - Helpers

    private enum Kind { case skip, file, folder, package }

    private func classify(_ v: URLResourceValues?) -> Kind {
        guard let v else { return .skip }
        if v.isSymbolicLink == true || v.isVolume == true { return .skip }
        guard v.isDirectory == true else { return .file }
        return (options.packagesAsFiles && v.isPackage == true) ? .package : .folder
    }

    private func contents(of url: URL) -> [(URL, URLResourceValues?)] {
        var opts: FileManager.DirectoryEnumerationOptions = []
        if !options.includeHidden { opts.insert(.skipsHiddenFiles) }
        do {
            return try FileManager.default.contentsOfDirectory(
                at: url, includingPropertiesForKeys: Self.keys, options: opts)
                .map { ($0, try? $0.resourceValues(forKeys: Self.keySet)) }
        } catch {
            // A folder that vanished during the scan holds nothing to count.
            let reason = error as NSError
            let vanished = reason.domain == NSCocoaErrorDomain && reason.code == NSFileReadNoSuchFileError
            if !vanished { progress.recordSkippedFolder() }
            return []
        }
    }

    private func fileEntry(_ url: URL, values v: URLResourceValues?) -> Partial {
        let isRepeat = (v?.linkCount ?? 1) > 1 && hardLinks.isRepeat(url)
        let size = isRepeat ? 0 : Int64(v?.totalFileAllocatedSize ?? v?.fileAllocatedSize ?? 0)
        let node = FileNode(url: url, isDirectory: false, modified: v?.contentModificationDate,
                            size: size, itemCount: 1)
        return (node, isRepeat ? [] : [LargeFile(url: url, size: size, modified: v?.contentModificationDate, isPackage: false)])
    }

    /// Bundles such as .app or .photoslibrary are measured fully but shown as
    /// a single item, which is how Finder presents them.
    private func packageEntry(_ url: URL, values v: URLResourceValues?) -> Partial {
        let inner = scanDirectorySync(url, values: v)
        let node = FileNode(url: url, isDirectory: false, isPackage: true,
                            modified: v?.contentModificationDate, lastChange: inner.node.lastChange,
                            size: inner.node.size, itemCount: inner.node.itemCount)
        return (node, [LargeFile(url: url, size: node.size, modified: node.modified, isPackage: true)])
    }

    private func report(_ leaves: [Partial], at url: URL) {
        let bytes = leaves.reduce(Int64(0)) { $0 + ($1.node.isPackage ? 0 : $1.node.size) }
        let files = leaves.reduce(0) { $0 + ($1.node.isPackage ? 0 : 1) }
        progress.record(files: files, bytes: bytes, current: url.path)
    }

    private func assemble(_ url: URL, values v: URLResourceValues?, parts: [Partial]) -> Partial {
        var children = parts.map(\.node).sorted { $0.size > $1.size }
        let total = children.reduce(Int64(0)) { $0 + $1.size }
        let count = children.reduce(0) { $0 + $1.itemCount }

        if children.count > options.childLimit {
            let tail = children[options.childLimit...]
            let tailSize = tail.reduce(Int64(0)) { $0 + $1.size }
            let tailCount = tail.reduce(0) { $0 + max(1, $1.itemCount) }
            children = Array(children.prefix(options.childLimit))
            children.append(FileNode(url: url.appendingPathComponent(".spacious-aggregate"),
                                     name: "\(tail.count.formatted()) smaller items",
                                     isDirectory: false, isAggregate: true, modified: nil,
                                     lastChange: tail.reduce(nil) { FileNode.later($0, $1.lastChange) },
                                     size: tailSize, itemCount: tailCount))
        }

        let largest = parts.flatMap(\.largest)
            .sorted { $0.size > $1.size }
            .prefix(options.largestFilesLimit)

        let node = FileNode(url: url, isDirectory: true, modified: v?.contentModificationDate,
                            size: total, itemCount: count, children: children)
        return (node, Array(largest))
    }
}

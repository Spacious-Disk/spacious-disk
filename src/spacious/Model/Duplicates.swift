import CryptoKit
import Foundation

/// Finds files with the same content (ADR-0033).
enum Duplicates {
    struct Copy: Identifiable, Hashable, Sendable {
        let url: URL
        let modified: Date
        /// The space that only this file uses. A clone shares its space, so it has 0.
        let ownBytes: Int64
        var id: String { url.path }
    }

    struct Group: Identifiable, Sendable {
        /// The digest of the content.
        let id: String
        let size: Int64
        /// Oldest first.
        var copies: [Copy]
        /// The space that the group gives back if one copy stays.
        var gain: Int64 { copies.reduce(0) { $0 + $1.ownBytes } - (copies.map(\.ownBytes).max() ?? 0) }
    }

    /// What a search covers.
    struct Scope: Sendable {
        var minimumSize: Int64 = 1_000_000
        /// Also the Library, hidden folders, and system folders, which belong to apps.
        var everywhere = false
        /// The rules of the user. A scan that folded items away leaves the search to apply them.
        var exclusions = Exclusions()
        var library = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask)[0]
        static let system = ["/System", "/Library", "/usr", "/private", "/opt", "/bin", "/sbin", "/cores"]

        func covers(folder name: String, path: String) -> Bool {
            // A copy in the Trash is no copy to keep.
            name != ".Trash" && (everywhere || !(name.hasPrefix(".") || path == library.path || Self.system.contains(path)))
        }
    }

    /// Counts that the view reads while a search runs.
    final class Progress: @unchecked Sendable {
        private let lock = NSLock()
        private var done: Int64 = 0
        private var total: Int64 = 0

        func expect(_ bytes: Int64) { lock.withLock { total += bytes } }
        func read(_ bytes: Int64) { lock.withLock { done += bytes } }
        /// The share of the bytes to compare, or nil while the app looks for files.
        var share: Double? { lock.withLock { total > 0 ? min(1, Double(done) / Double(total)) : nil } }
    }

    // MARK: Search

    /// Runs off the main thread, so `root` must not change meanwhile.
    static func find(in root: FileNode, scope: Scope, progress: Progress) async throws -> [Group] {
        let found = try files(of: candidates(in: root, scope: scope))
        // Files of one size, then files with one sample, then files with one digest.
        var bySize: [Int64: [File]] = [:]
        for file in found { bySize[file.size, default: []].append(file) }
        let sameSize = bySize.values.filter { $0.count > 1 }.flatMap { $0 }
        let samples = try await digests(of: sameSize, limit: sampleSize)
        var bySample: [String: [File]] = [:]
        for (file, digest) in samples { bySample["\(file.size) \(digest)", default: []].append(file) }
        let sameSample = bySample.values.filter { $0.count > 1 }.flatMap { $0 }

        progress.expect(sameSample.reduce(0) { $0 + $1.size })
        let whole = try await digests(of: sameSample, limit: nil, progress: progress)
        var byContent: [String: [File]] = [:]
        for (file, digest) in whole { byContent["\(file.size) \(digest)", default: []].append(file) }
        return byContent.filter { $0.value.count > 1 }.map { key, files in
            Group(id: key, size: files[0].size, copies: files.map {
                Copy(url: $0.url, modified: $0.modified, ownBytes: ownBytes(of: $0.url))
            }.sorted { ($0.modified, $0.id) < ($1.modified, $1.id) })
        }.sorted { ($0.gain, $0.size, $1.id) > ($1.gain, $1.size, $0.id) }
    }

    /// The paths of the files that are big enough. The tree names most of them. Where the
    /// scan folded items away, the search reads the folder again.
    private static func candidates(in root: FileNode, scope: Scope) throws -> [URL] {
        var urls: [URL] = []
        var pending = [root]
        while let folder = pending.popLast() {
            try Task.checkCancellation()
            var known = Set<String>()
            var hasFolded = false
            for child in folder.children {
                if child.isAggregate { hasFolded = child.size >= scope.minimumSize }
                guard child.isItem else { continue }
                known.insert(child.name)
                guard child.size >= scope.minimumSize else { continue }
                if child.isDirectory {
                    if scope.covers(folder: child.name, path: child.url.path) { pending.append(child) }
                } else if !child.isPackage {
                    urls.append(child.url)
                }
            }
            if hasFolded { try addFolded(in: folder.url, known: known, scope: scope, to: &urls) }
        }
        return urls
    }

    private static func addFolded(in folder: URL, known: Set<String>, scope: Scope, to urls: inout [URL]) throws {
        let keys: [URLResourceKey] = [.isDirectoryKey, .isPackageKey, .isSymbolicLinkKey, .isVolumeKey, .totalFileAllocatedSizeKey]
        var pending = [folder]
        while let current = pending.popLast() {
            try Task.checkCancellation()
            autoreleasepool {
                let items = (try? FileManager.default.contentsOfDirectory(at: current, includingPropertiesForKeys: keys)) ?? []
                for item in items {
                    let name = item.lastPathComponent
                    if current == folder, known.contains(name) { continue }
                    if scope.exclusions.skips(name, in: current.path) { continue }
                    guard let values = try? item.resourceValues(forKeys: Set(keys)),
                          values.isSymbolicLink != true, values.isVolume != true, values.isPackage != true else { continue }
                    let url = current.appendingPathComponent(name, isDirectory: values.isDirectory == true)
                    if values.isDirectory == true {
                        if scope.covers(folder: name, path: url.path) { pending.append(url) }
                    } else if Int64(values.totalFileAllocatedSize ?? 0) >= scope.minimumSize {
                        urls.append(url)
                    }
                }
            }
        }
    }

    // MARK: Files

    struct File: Sendable {
        let url: URL
        let size: Int64
        let modified: Date
    }

    /// What tells one state of a file from another.
    static func state(of url: URL) -> (size: Int64, modified: Date, info: stat)? {
        var info = stat()
        guard lstat(url.path, &info) == 0, info.st_mode & S_IFMT == S_IFREG else { return nil }
        let time = Double(info.st_mtimespec.tv_sec) + Double(info.st_mtimespec.tv_nsec) / 1e9
        return (Int64(info.st_size), Date(timeIntervalSince1970: time), info)
    }

    /// Drops second names of one file, files in the cloud, and files that the user can't
    /// remove. A read of a file in the cloud would download it.
    private static func files(of urls: [URL]) throws -> [File] {
        struct FileID: Hashable { let device: dev_t, number: ino_t }
        var seen = Set<FileID>()
        var writable: [String: Bool] = [:]
        var files: [File] = []
        for url in urls {
            try Task.checkCancellation()
            guard let state = state(of: url), state.size > 0, state.info.st_flags & UInt32(SF_DATALESS) == 0 else { continue }
            let folder = url.deletingLastPathComponent().path
            let isOpen = writable[folder] ?? (access(folder, W_OK) == 0)
            writable[folder] = isOpen
            guard isOpen, seen.insert(FileID(device: state.info.st_dev, number: state.info.st_ino)).inserted else { continue }
            files.append(File(url: url, size: state.size, modified: state.modified))
        }
        return files
    }

    /// The space that only this file uses. macOS reports 0 for a clone.
    static func ownBytes(of url: URL) -> Int64 {
        var request = attrlist()
        request.bitmapcount = u_short(ATTR_BIT_MAP_COUNT)
        request.forkattr = attrgroup_t(ATTR_CMNEXT_PRIVATESIZE)
        // The answer holds its own length in 4 bytes, and then the size.
        var answer = [UInt8](repeating: 0, count: 12)
        let options = UInt32(FSOPT_ATTR_CMN_EXTENDED | FSOPT_NOFOLLOW)
        if getattrlist(url.path, &request, &answer, answer.count, options) == 0 {
            return answer.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 4, as: Int64.self) }
        }
        // A disk without clones has no such figure.
        return state(of: url).map { Int64($0.info.st_blocks) * 512 } ?? 0
    }

    // MARK: Digests

    private static let sampleSize = 16_384
    private static let chunkSize = 1 << 20

    /// Reads four files at a time. A file that the app can't read has no digest.
    private static func digests(of files: [File], limit: Int?, progress: Progress? = nil) async throws -> [(File, String)] {
        try await withThrowingTaskGroup(of: (File, String)?.self) { group in
            var next = files.makeIterator()
            func add() {
                guard let file = next.next() else { return }
                group.addTask {
                    try digest(of: file, sample: limit, progress: progress).map { (file, $0) }
                }
            }
            for _ in 0..<4 { add() }
            var found: [(File, String)] = []
            while let result = try await group.next() {
                if let result { found.append(result) }
                add()
            }
            return found
        }
    }

    /// The digest of a whole file, or of its first and last `sample` bytes.
    private static func digest(of file: File, sample: Int?, progress: Progress?) throws -> String? {
        let descriptor = open(file.url.path, O_RDONLY | O_NOFOLLOW)
        guard descriptor >= 0 else { return nil }
        defer { close(descriptor) }
        // The content would push other files out of the cache.
        _ = fcntl(descriptor, F_NOCACHE, 1)
        var hash = SHA256()
        var buffer = [UInt8](repeating: 0, count: sample ?? chunkSize)

        func add(at offset: Int64) -> Int {
            let count = pread(descriptor, &buffer, buffer.count, off_t(offset))
            if count > 0 { buffer.withUnsafeBytes { hash.update(bufferPointer: UnsafeRawBufferPointer(rebasing: $0[..<count])) } }
            return count
        }

        if let sample {
            guard add(at: 0) > 0 else { return nil }
            if file.size > Int64(sample) { guard add(at: max(Int64(sample), file.size - Int64(sample))) > 0 else { return nil } }
        } else {
            var offset: Int64 = 0
            while offset < file.size {
                try Task.checkCancellation()
                let count = add(at: offset)
                guard count > 0 else { return nil }
                offset += Int64(count)
                progress?.read(Int64(count))
            }
            // A file that grew or shrank meanwhile isn't a safe match.
            guard let now = state(of: file.url), now.size == file.size, now.modified == file.modified else { return nil }
        }
        return hash.finalize().map { String(format: "%02x", $0) }.joined()
    }
}

/// One search for duplicates, its results, and what the user selected.
@MainActor @Observable
final class DuplicateSearch {
    enum Phase: Equatable { case idle, running, finished }
    enum Keep { case newest, oldest }

    private(set) var phase: Phase = .idle
    private(set) var groups: [Duplicates.Group] = []
    private(set) var selection = Set<Duplicates.Copy.ID>()
    private(set) var share: Double?
    var scope = Duplicates.Scope()
    @ObservationIgnored private var task: Task<Void, Never>?

    /// Copies the tree first, because the user can change the original during the search.
    func start(in root: FileNode, exclusions: Exclusions = ScanOptions.current.exclusions) {
        cancel()
        scope.exclusions = exclusions
        selection = []
        groups = []
        share = nil
        phase = .running
        let progress = Duplicates.Progress()
        let scope = scope
        let path = root.url.path
        let items = SavedScan.items(of: root, minimumSize: min(SavedScan.minimumSize, scope.minimumSize))
        task = Task { [weak self] in
            let worker = Task.detached(priority: .userInitiated) { () -> [Duplicates.Group] in
                guard let tree = SavedScan.tree(of: items, at: path) else { return [] }
                return try await Duplicates.find(in: tree, scope: scope, progress: progress)
            }
            let ticker = Task { [weak self] in
                while !Task.isCancelled {
                    self?.share = progress.share
                    try? await Task.sleep(for: .milliseconds(200))
                }
            }
            defer { ticker.cancel() }
            let found = try? await withTaskCancellationHandler { try await worker.value } onCancel: { worker.cancel() }
            guard let self, !Task.isCancelled else { return }
            self.show(found ?? [])
        }
    }

    func cancel() {
        task?.cancel()
        task = nil
        if phase == .running { phase = .idle }
    }

    func reset() {
        cancel()
        show([])
        phase = .idle
    }

    func show(_ groups: [Duplicates.Group]) {
        self.groups = groups
        selection = []
        phase = .finished
    }

    // MARK: Selection

    /// One copy in each group always stays.
    func canSelect(_ copy: Duplicates.Copy, in group: Duplicates.Group) -> Bool {
        selection.contains(copy.id) || group.copies.filter { !selection.contains($0.id) }.count > 1
    }

    func toggle(_ copy: Duplicates.Copy, in group: Duplicates.Group) {
        if selection.contains(copy.id) {
            selection.remove(copy.id)
        } else if canSelect(copy, in: group) {
            selection.insert(copy.id)
        }
    }

    func selectExtras(keep: Keep) {
        selection = Set(groups.flatMap { keep == .oldest ? $0.copies.dropFirst() : $0.copies.dropLast() }.map(\.id))
    }

    func clearSelection() { selection = [] }

    /// The space that the selected copies use alone. Clones of a file count as 0.
    var selectedBytes: Int64 {
        groups.reduce(0) { sum, group in
            sum + group.copies.reduce(0) { $0 + (selection.contains($1.id) ? $1.ownBytes : 0) }
        }
    }

    /// The selected copies with their size on disk, which is what the tree counts.
    var selectedItems: [(url: URL, size: Int64)] {
        groups.flatMap { group in
            group.copies.filter { selection.contains($0.id) }.map { copy in
                (url: copy.url, size: Duplicates.state(of: copy.url).map { Int64($0.info.st_blocks) * 512 } ?? 0)
            }
        }
    }

    /// Checks the files again right before a move. A changed file stays. So does a whole
    /// group if no unchanged copy would remain.
    /// With `paths`, it checks only those of the selected files.
    func checkedSelection(of paths: Set<String>? = nil) -> (items: [(url: URL, size: Int64)], skipped: [String]) {
        var items: [(url: URL, size: Int64)] = []
        var skipped: [String] = []
        func isUnchanged(_ copy: Duplicates.Copy, _ group: Duplicates.Group) -> Bool {
            guard let state = Duplicates.state(of: copy.url) else { return false }
            return state.size == group.size && state.modified == copy.modified
        }
        for group in groups {
            let selected = group.copies.filter { selection.contains($0.id) && paths?.contains($0.id) ?? true }
            guard !selected.isEmpty else { continue }
            guard group.copies.contains(where: { !selection.contains($0.id) && isUnchanged($0, group) }) else {
                skipped += selected.map { "\($0.url.lastPathComponent): the copy to keep has changed or is gone" }
                continue
            }
            for copy in selected {
                if isUnchanged(copy, group), let state = Duplicates.state(of: copy.url) {
                    items.append((copy.url, Int64(state.info.st_blocks) * 512))
                } else {
                    skipped.append("\(copy.url.lastPathComponent): the file has changed since the search")
                }
            }
        }
        return (items, skipped)
    }

    /// Drops what left the disk. One copy alone is no duplicate.
    func drop(_ path: String) {
        guard !groups.isEmpty else { return }
        for index in groups.indices {
            groups[index].copies.removeAll { $0.id == path || $0.id.hasPrefix(path + "/") }
            // The copy to keep can go away in another view. Then the newest one stays.
            if groups[index].copies.allSatisfy({ selection.contains($0.id) }), let newest = groups[index].copies.last {
                selection.remove(newest.id)
            }
        }
        groups.removeAll { $0.copies.count < 2 }
        selection.formIntersection(groups.flatMap { $0.copies.map(\.id) })
    }
}

import SwiftUI
import AppKit

enum Location: Hashable, Identifiable {
    case home, downloads, documents, desktop, applications, startupDisk
    case custom(URL)

    var id: String { url.path }

    static let standard: [Location] = [.home, .downloads, .documents, .desktop, .applications]
    /// The location that a new window shows (ADR-0021).
    static let first: Location = .startupDisk

    var url: URL {
        let fm = FileManager.default
        switch self {
        case .home: return fm.homeDirectoryForCurrentUser
        case .downloads: return fm.urls(for: .downloadsDirectory, in: .userDomainMask)[0]
        case .documents: return fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        case .desktop: return fm.urls(for: .desktopDirectory, in: .userDomainMask)[0]
        case .applications: return URL(fileURLWithPath: "/Applications")
        case .startupDisk: return URL(fileURLWithPath: "/")
        case .custom(let url): return url
        }
    }

    var title: String {
        switch self {
        case .home: "Home"
        case .downloads: "Downloads"
        case .documents: "Documents"
        case .desktop: "Desktop"
        case .applications: "Applications"
        case .startupDisk: VolumeInfo.startupName
        case .custom(let url): url.lastPathComponent
        }
    }

    var symbol: String {
        switch self {
        case .home: "house"
        case .downloads: "arrow.down.circle"
        case .documents: "doc"
        case .desktop: "menubar.dock.rectangle"
        case .applications: "square.grid.3x3"
        case .startupDisk: "internaldrive"
        case .custom(let url): url.deletingLastPathComponent().path == "/Volumes" ? "externaldrive" : "folder"
        }
    }
}

enum ResultsMode: String, CaseIterable, Identifiable {
    case folders = "Folders"
    case files = "Largest Files"
    case suggestions = "Suggestions"
    case statistics = "Statistics"
    case search = "Search"
    case duplicates = "Duplicates"
    case changes = "Changes"
    var id: String { rawValue }
}

/// Owns the scan of one location: lifecycle, live progress, the resulting
/// tree, drill-down position and Trash operations.
@MainActor @Observable
final class ScanModel {
    enum Phase: Equatable { case idle, scanning, finished, failed(String) }

    let location: Location
    private(set) var phase: Phase = .idle
    private(set) var root: FileNode?
    var current: FileNode?
    private(set) var largestFiles: [LargeFile] = []
    private(set) var suggestions: [Suggestions.Group] = []
    /// The files by extension and age, as of the scan (ADR-0031).
    private(set) var statistics: ScanStatistics?
    /// Narrows the largest files. The statistics set it too.
    var fileFilter = FileFilter()
    var search = ScanSearch()
    /// Goes up each time the user asks for the search field.
    private(set) var searchRequests = 0
    let duplicates = DuplicateSearch()
    /// Changes each time the tree gains or loses an item.
    private(set) var treeVersion = 0
    private(set) var scannedFiles = 0
    private(set) var scannedBytes: Int64 = 0
    private(set) var currentPath = ""
    /// The space that the running scan should find, if the app can tell (ADR-0024).
    private(set) var expectedBytes: Int64?
    /// Folders that refused a read in the scan that produced `root`.
    private(set) var skippedFolders = 0
    /// The paths of those folders, up to `ScanProgress.skippedLimit`.
    private(set) var skippedList: [SkippedFolder] = []
    /// How many items the rules of the user left out of the scan (ADR-0037).
    private(set) var excluded = 0
    /// Used and Available, if the location is a whole disk.
    private(set) var disk: VolumeInfo?
    private(set) var startedAt: Date?
    /// When the scan behind these results ended.
    private(set) var scannedAt: Date?
    /// The location whose scan gave these results, if it isn't this one (ADR-0023).
    private(set) var source: Location?
    /// True if these results come from a file and not from a scan since the app opened.
    private(set) var isRestored = false
    /// The scans of this location before the current one, oldest first (ADR-0036).
    private(set) var earlierScans: [ScanStore.Entry] = []
    /// The scan that the app compares this one with, without its small items. It starts as
    /// the scan before this one, and the user can pick another.
    private(set) var previous: (root: FileNode, date: Date)?
    /// Goes up with each pick and each new result, so an older load can't replace a newer one.
    @ObservationIgnored private var comparison = 0
    private(set) var duration: TimeInterval = 0
    var mode: ResultsMode = .folders
    /// Direction of the last navigation, used to pick the push transition edge.
    private(set) var forward = true

    @ObservationIgnored private var scanTask: Task<Void, Never>?
    @ObservationIgnored private var pollTask: Task<Void, Never>?

    /// Tell the other locations about a finished scan, and about an item that left a tree.
    @ObservationIgnored var onFinish: (() -> Void)?
    @ObservationIgnored var onRemoval: ((String, FileNode) -> Void)?
    @ObservationIgnored var onTrashChange: ((FileNode, FileNode) -> Void)?

    /// Keeps the results for the next start, or nil for a model that saves nothing.
    @ObservationIgnored private let store: ScanStore?
    /// The last write to the store.
    @ObservationIgnored private(set) var saving: Task<Void, Never>?

    /// The Trash of the startup disk. Only tests replace it.
    let trash: URL
    /// What the user moved to the Trash from here, if the scan doesn't cover the Trash.
    private var looseTrash: Int64 = 0
    /// True once the user has moved an item to the Trash from this location.
    private(set) var hasMoved = false

    /// Sends one item to the Trash. Only tests replace it (ADR-0007).
    @ObservationIgnored private let moveItem: (URL) throws -> Void
    /// Reads the size of a disk, or nil for a folder. Only tests replace it.
    @ObservationIgnored private let readDisk: (URL) -> VolumeInfo?
    @ObservationIgnored private let options: () -> ScanOptions

    init(location: Location,
         trash: URL = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".Trash"),
         moveItem: @escaping (URL) throws -> Void = {
             try FileManager.default.trashItem(at: $0, resultingItemURL: nil)
         },
         readDisk: @escaping (URL) -> VolumeInfo? = { VolumeInfo(at: $0) },
         store: ScanStore? = nil,
         options: @escaping () -> ScanOptions = { .current }) {
        self.location = location
        self.trash = trash
        self.moveItem = moveItem
        self.readDisk = readDisk
        self.store = store
        self.options = options
    }

    var isScanning: Bool { phase == .scanning }

    /// How far the scan is, or nil if the app can't tell. A running scan stops at 0.99. A
    /// finished one is at 1, because the scan screen still fades out then (ADR-0029).
    var progress: Double? {
        let share = Self.share(of: scannedBytes, expected: expectedBytes)
        return isScanning ? share : share.map { _ in 1 }
    }

    static func share(of found: Int64, expected: Int64?) -> Double? {
        guard let expected, expected > 0 else { return nil }
        return min(0.99, Double(found) / Double(expected))
    }

    func start() {
        cancel()
        let progress = ScanProgress()
        let scanner = DiskScanner(options: options(), progress: progress)
        let url = location.url
        scannedFiles = 0; scannedBytes = 0; currentPath = url.path
        expectedBytes = root?.foundSize ?? readDisk(url).map { $0.used - $0.systemVolumes }
        startedAt = .now
        let isKept = store != nil && ScanStore.keeps(url.path)
        withAnimation(.smooth) { phase = .scanning }

        pollTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(120))
                // A cancelled sleep returns at once. Don't show the old counts.
                guard !Task.isCancelled else { return }
                let snap = progress.snapshot
                withAnimation(.snappy) {
                    self?.scannedFiles = snap.files
                    self?.scannedBytes = snap.bytes
                }
                self?.currentPath = snap.current
            }
        }

        scanTask = Task { [weak self] in
            // Detached so the walk runs off the main actor; cancellation is
            // forwarded explicitly because detached tasks don't inherit it.
            let worker = Task.detached(priority: .userInitiated) {
                let result = await scanner.scan(root: url)
                if Task.isCancelled { return (result, [Suggestions.Group](), [SavedScan.Item]()) }
                return (result, Suggestions.find(in: result.node), isKept ? SavedScan.items(of: result.node) : [])
            }
            let (result, suggestions, items) = await withTaskCancellationHandler {
                await worker.value
            } onCancel: {
                worker.cancel()
            }
            guard let self, !Task.isCancelled else { return }
            self.pollTask?.cancel()
            self.duration = Date.now.timeIntervalSince(self.startedAt ?? .now)
            self.comparison += 1
            if let root = self.root, let date = self.scannedAt,
               let old = SavedScan.tree(of: SavedScan.items(of: root), at: url.path) {
                self.previous = (old, date)
            }
            withAnimation(.smooth(duration: 0.45)) {
                self.disk = self.readDisk(url)
                self.accountForDisk(in: result.node)
                self.skippedFolders = progress.snapshot.skipped
                self.skippedList = progress.skippedList.sorted { $0.path < $1.path }
                self.excluded = progress.excluded
                self.root = result.node
                self.current = result.node
                self.largestFiles = result.largest
                self.suggestions = suggestions
                self.statistics = progress.statistics
                self.treeVersion += 1
                self.scannedAt = .now
                self.source = nil
                self.isRestored = false
                self.duplicates.reset()
                self.phase = .finished
            }
            if isKept { self.save(items, inHistory: true) }
            self.onFinish?()
        }
    }

    func cancel() {
        scanTask?.cancel(); pollTask?.cancel()
        scanTask = nil; pollTask = nil
        if phase == .scanning {
            expectedBytes = nil
            withAnimation(.smooth) { phase = root == nil ? .idle : .finished }
        }
    }

    // MARK: Saved results (ADR-0028)

    /// Shows the results of the last scan from the store, unless newer ones are here.
    func restore() async {
        let path = location.url.path
        guard let store, ScanStore.keeps(path) else { return }
        let loaded = await Task.detached(priority: .userInitiated) { () -> (scan: SavedScan, root: FileNode, earlier: [ScanStore.Entry], old: FileNode?)? in
            guard let scan = store.load(path), let root = SavedScan.tree(of: scan.items, at: path) else { return nil }
            let earlier = store.history(of: path).filter { $0.date < scan.scannedAt }
            let old = earlier.last.flatMap { store.load($0, of: path) }.flatMap { SavedScan.tree(of: $0.items, at: path) }
            return (scan, root, earlier, old)
        }.value
        guard let (scan, root, earlier, old) = loaded, !isScanning, scannedAt.map({ $0 < scan.scannedAt }) ?? true else { return }
        withAnimation(.smooth) {
            disk = scan.disk
            accountForDisk(in: root)
            skippedFolders = scan.skippedCount
            skippedList = scan.skipped
            excluded = scan.excluded ?? 0
            self.root = root
            current = root
            largestFiles = root.largestFiles(limit: ScanOptions.current.largestFilesLimit)
            suggestions = Suggestions.find(in: root)
            statistics = scan.statistics ?? ScanStatistics(of: root)
            treeVersion += 1
            duration = scan.duration
            scannedAt = scan.scannedAt
            source = nil
            isRestored = true
            phase = .finished
            earlierScans = earlier
            duplicates.reset()
            comparison += 1
            // The other locations take this over in `onFinish`, so it must be here by then.
            if let old, let last = earlier.last { previous = (old, last.date) }
        }
        onFinish?()
    }

    /// Picks the scan that the app compares the current one with (ADR-0036).
    func compare(with entry: ScanStore.Entry) async {
        let path = location.url.path
        comparison += 1
        let request = comparison
        guard let store, previous?.date != entry.date else { return }
        let old = await Task.detached(priority: .userInitiated) {
            store.load(entry, of: path).flatMap { SavedScan.tree(of: $0.items, at: path) }
        }.value
        // A new scan can end, or the results can come from a wider one, in the meantime.
        guard let old, request == comparison else { return }
        previous = (old, entry.date)
    }

    /// The differences between the picked scan and the current results.
    func findChanges() async -> [ScanChange] {
        guard let root, let old = previous?.root.node(at: root.url.path) else { return [] }
        // Fold both the same way, or each small item would count as new.
        let items = SavedScan.items(of: root), path = root.url.path
        return await Task.detached(priority: .userInitiated) {
            guard let new = SavedScan.tree(of: items, at: path) else { return [] }
            return ScanChange.find(from: old, to: new, minimum: Self.minimumChange)
        }.value
    }

    /// Writes the results to the store. Without `items`, it reads them from the tree.
    private func save(_ items: [SavedScan.Item]? = nil, inHistory: Bool = false, after delay: Duration = .zero) {
        let path = location.url.path
        guard let store, source == nil, ScanStore.keeps(path) else { return }
        saving?.cancel()
        saving = Task { [weak self] in
            if delay > .zero { try? await Task.sleep(for: delay) }
            // The user can turn the setting off during the delay.
            guard !Task.isCancelled, ScanStore.keeps(path), let self, let root = self.root,
                  let date = self.scannedAt, self.source == nil else { return }
            let scan = SavedScan(path: path, scannedAt: date, duration: self.duration, disk: self.disk,
                                 skippedCount: self.skippedFolders, skipped: self.skippedList,
                                 items: items ?? SavedScan.items(of: root), statistics: self.statistics, excluded: self.excluded)
            let earlier = await Task.detached(priority: .utility) { () -> [ScanStore.Entry]? in
                try? store.save(scan)
                guard inHistory else { return nil }
                try? store.record(scan)
                return store.history(of: path).filter { $0.date < date }
            }.value
            guard let earlier, self.scannedAt == date else { return }
            self.earlierScans = earlier
            // A scan can start before the saved one has loaded. Then the history has the last one.
            if self.previous == nil, let last = earlier.last { await self.compare(with: last) }
        }
    }

    /// The smallest change that a row shows.
    nonisolated static let minimumChange: Int64 = 10_000_000

    /// How much each item of a folder grew or shrank since the scan before this one. An
    /// item that the old scan may have folded away counts as new only if it is far bigger
    /// than everything that the old scan folded.
    func changes(in folder: FileNode) -> [FileNode.ID: Int64] {
        guard let old = previous?.root.node(at: folder.url.path) else { return [:] }
        var sizes: [String: Int64] = [:]
        var folded: Int64 = 0
        for child in old.children {
            if child.isItem { sizes[child.name] = child.size } else if child.isAggregate { folded = child.size }
        }
        var changes: [FileNode.ID: Int64] = [:]
        for child in folder.children where child.isItem {
            let change: Int64
            if let before = sizes[child.name] {
                change = child.size - before
            } else if child.size / 10 > folded {
                change = child.size
            } else {
                continue
            }
            if abs(change) >= Self.minimumChange { changes[child.id] = change }
        }
        return changes
    }

    // MARK: Shared results (ADR-0023)

    /// Shows a part of the results of a wider scan, if that scan is newer. Both models
    /// then hold the same nodes. Returns false if the scan doesn't cover this location.
    @discardableResult
    func adopt(from other: ScanModel) -> Bool {
        let path = location.url.path
        guard other !== self, !isScanning, other.phase == .finished, let date = other.scannedAt,
              scannedAt.map({ $0 < date }) ?? true,
              let top = other.root, let node = top.node(at: path), node !== top, node.isDirectory,
              !other.skippedList.contains(where: { $0.path == path }) else { return false }
        duplicates.reset()
        comparison += 1
        root = node
        current = node
        largestFiles = node.largestFiles(limit: ScanOptions.current.largestFilesLimit)
        suggestions = Suggestions.find(in: node)
        statistics = ScanStatistics(of: node)
        treeVersion += 1
        skippedList = other.skippedList.filter { $0.path.hasPrefix(path + "/") }
        skippedFolders = skippedList.count
        // The wider scan has one count for all of its parts.
        excluded = other.excluded
        disk = nil
        duration = other.duration
        scannedAt = date
        source = other.source ?? other.location
        isRestored = other.isRestored
        previous = other.previous
        // The history belongs to scans of this location alone.
        earlierScans = []
        phase = .finished
        return true
    }

    /// Updates the lists after another model took an item out of the tree that both share.
    func followRemoval(of path: String, in top: FileNode) {
        guard let root, root.lineage.first === top else { return }
        if (root.url.path + "/").hasPrefix(path + "/") {
            // The folder of this location is gone, so there is nothing to show.
            duplicates.reset()
            self.root = nil
            current = nil
            largestFiles = []
            suggestions = []
            statistics = nil
            skippedList = []
            skippedFolders = 0
            scannedAt = nil
            source = nil
            if !isScanning { phase = .idle }
            return
        }
        dropFromLists(path)
        if let current, (current.url.path + "/").hasPrefix(path + "/") { self.current = root }
        refreshDisk()
        save(after: .seconds(1))
    }

    private func dropFromLists(_ path: String) {
        treeVersion += 1
        duplicates.drop(path)
        largestFiles.removeAll { $0.url.path == path || $0.url.path.hasPrefix(path + "/") }
        suggestions = Suggestions.removing(path, from: suggestions)
    }

    // MARK: Navigation

    /// False at the folder of this location, even if the tree goes further up.
    var canGoUp: Bool { current?.parent != nil && current?.id != root?.id }

    /// The folders from the folder of this location down to `node`.
    func lineage(of node: FileNode) -> [FileNode] {
        let all = node.lineage
        return Array(all.drop { $0.id != root?.id })
    }

    func open(_ node: FileNode) {
        guard node.canOpen else { return }
        forward = node.parent?.id == current?.id || !(current?.lineage.contains(node) ?? false)
        withAnimation(.smooth(duration: 0.35)) { current = node }
    }

    /// Lists the large files of one kind or with one extension.
    func showFiles(_ filter: FileFilter) {
        fileFilter = filter
        withAnimation(.smooth) { mode = .files }
    }

    func find() {
        searchRequests += 1
        withAnimation(.smooth) { mode = .search }
    }

    /// Opens the folder that holds an item.
    func showInFolders(_ node: FileNode) {
        withAnimation(.smooth) { mode = .folders }
        if let parent = node.parent { open(parent) }
    }

    func goUp() {
        guard canGoUp, let parent = current?.parent else { return }
        forward = false
        withAnimation(.smooth(duration: 0.35)) { current = parent }
    }

    func reveal(_ urls: [URL]) {
        NSWorkspace.shared.activateFileViewerSelecting(urls)
    }

    // MARK: Report (ADR-0035)

    /// True while the sheet for a report is open.
    var isExporting = false

    /// The folder that a report covers: the open one in the Folders view, or the whole scan.
    var reportFolder: FileNode? { mode == .folders ? current ?? root : root }

    func report(levels: Int? = nil, minimumSize: Int64 = 0) -> Report? {
        guard let folder = reportFolder, let scannedAt else { return nil }
        let isWhole = folder === root
        return Report(of: folder, scannedAt: scannedAt, disk: isWhole ? disk : nil,
                      statistics: isWhole ? statistics : ScanStatistics(of: folder),
                      levels: levels, minimumSize: minimumSize)
    }

    // MARK: Trash

    /// Moves items to the Trash (recoverable) and updates the tree in place.
    func moveToTrash(_ items: [(url: URL, size: Int64)]) -> [String] {
        var failures: [String] = []
        // A search can list a folder and an item inside it. The folder takes the item along.
        let paths = Set(items.map(\.url.path))
        // A duplicate can change after the search, so check each one right before the move.
        let wanted = duplicates.selection.intersection(paths)
        let checked = duplicates.checkedSelection(of: wanted)
        failures += checked.skipped
        let blocked = wanted.subtracting(checked.items.map(\.url.path))
        let items = items.filter { item in
            if blocked.contains(item.url.path) { return false }
            var folder = item.url.deletingLastPathComponent()
            while folder.path != "/" {
                if paths.contains(folder.path) { return false }
                folder.deleteLastPathComponent()
            }
            return true
        }
        var moved = 0
        for item in items {
            do {
                try moveItem(item.url)
                moved += 1
                let path = item.url.path
                withAnimation(.smooth) {
                    // The tree can belong to a wider scan, so start at its top.
                    let top = root?.lineage.first
                    let count = top?.applyRemoval(ofPath: path, bytes: item.size)
                    addToTrash(path, bytes: item.size, items: count ?? 0)
                    dropFromLists(path)
                    // Another view can remove the folder that the Folders view shows.
                    if let current, (current.url.path + "/").hasPrefix(path + "/") { self.current = root }
                    if let top { onRemoval?(path, top) }
                }
            } catch {
                failures.append("\(item.url.lastPathComponent): \(error.localizedDescription)")
            }
        }
        refreshDisk()
        if moved > 0 { save(after: .seconds(1)) }
        return failures
    }

    // MARK: Size of the Trash (ADR-0025)

    /// The Trash in the tree, if the scan could read it.
    private var trashNode: FileNode? {
        guard let node = root?.lineage.first?.node(at: trash.path), node.isDirectory,
              !skippedTrash else { return nil }
        return node
    }
    private var skippedTrash: Bool { skippedList.contains { $0.path == trash.path } }

    /// True if the scan covers the Trash. Otherwise, the app knows only what the user moved.
    var knowsTrash: Bool { trashNode != nil }
    var trashSize: Int64 { trashNode?.size ?? looseTrash }

    /// A disk other than the startup disk has a Trash of its own.
    private func addToTrash(_ path: String, bytes: Int64, items: Int) {
        guard !path.hasPrefix("/Volumes/"), !path.hasPrefix(trash.path + "/") else { return }
        hasMoved = true
        if let trashNode { trashNode.grow(by: bytes, items: items) } else { looseTrash += bytes }
    }

    /// Measures the Trash again, because the user empties it in Finder.
    func refreshTrash() async {
        guard !isScanning, trashSize > 0 else { return }
        let url = trash
        let progress = ScanProgress()
        let scanner = DiskScanner(options: .current, progress: progress)
        let newer = await Task.detached { await scanner.scan(root: url).node }.value
        let isClosed = progress.skippedList.contains { $0.path == url.path }
        guard !isClosed, !isScanning else { return }
        guard let node = trashNode else {
            looseTrash = min(looseTrash, newer.size)
            return
        }
        guard node.size != newer.size || node.itemCount != newer.itemCount else { return }
        withAnimation(.smooth) {
            node.replaceContents(with: newer)
            let top = node.lineage[0]
            followTrash(node, in: top)
            onTrashChange?(node, top)
        }
    }

    /// Drops what left the Trash, in each location that shows the same tree.
    func followTrash(_ node: FileNode, in top: FileNode) {
        guard let root, root.lineage.first === top else { return }
        treeVersion += 1
        let prefix = node.url.path + "/"
        let gone = largestFiles.map(\.url.path).filter { $0.hasPrefix(prefix) && node.node(at: $0) == nil }
        largestFiles.removeAll { gone.contains($0.url.path) }
        if let current, current.url.path.hasPrefix(prefix) { self.current = root.node(at: node.url.path) ?? root }
        refreshDisk()
        save(after: .seconds(1))
    }

    /// The Trash still takes up space, so Used stays until the user empties it.
    /// If the disk is gone, the last figures stay.
    private func refreshDisk() {
        guard let root, let last = disk else { return }
        withAnimation(.smooth) {
            disk = readDisk(location.url) ?? last
            accountForDisk(in: root)
        }
    }

    private func accountForDisk(in root: FileNode) {
        if let disk { root.account(forUsed: disk.used, systemVolumes: disk.systemVolumes) }
    }
}

/// Keeps one ScanModel per sidebar location so results survive switching. A location
/// inside a finished scan shows a part of that scan (ADR-0023).
@MainActor
final class SessionStore {
    private var sessions: [Location: ScanModel] = [:]
    private let make: @MainActor (Location) -> ScanModel

    init(make: @escaping @MainActor (Location) -> ScanModel = { ScanModel(location: $0) }) { self.make = make }

    func session(for location: Location) -> ScanModel {
        let model = sessions[location] ?? add(location)
        let newestFirst = sessions.values.sorted { ($0.scannedAt ?? .distantPast) > ($1.scannedAt ?? .distantPast) }
        for other in newestFirst where model.adopt(from: other) { break }
        return model
    }

    /// Stops and drops the scan of a disk that went away. Another disk can take its name.
    func forget(_ location: Location) {
        sessions.removeValue(forKey: location)?.cancel()
    }

    private func add(_ location: Location) -> ScanModel {
        let model = make(location)
        sessions[location] = model
        Task { await model.restore() }
        model.onFinish = { [weak self, weak model] in
            guard let self, let model else { return }
            for other in self.sessions.values where other.root == nil { other.adopt(from: model) }
        }
        model.onRemoval = { [weak self, weak model] path, top in
            guard let self else { return }
            for other in self.sessions.values where other !== model { other.followRemoval(of: path, in: top) }
        }
        model.onTrashChange = { [weak self, weak model] node, top in
            guard let self else { return }
            for other in self.sessions.values where other !== model { other.followTrash(node, in: top) }
        }
        return model
    }
}

/// The space on one disk. Used holds files, Available holds none, and the two add
/// up to the total. Files that macOS can clear count as Used.
struct VolumeInfo: Codable, Sendable {
    let name: String
    let total: Int64
    let available: Int64
    /// Space on the hidden macOS volumes of the startup disk. Used includes it.
    var systemVolumes: Int64 = 0
    var used: Int64 { total - available }
    var fraction: Double { total > 0 ? Double(used) / Double(total) : 0 }

    static func startupDisk() -> VolumeInfo? { VolumeInfo(at: URL(fileURLWithPath: "/")) }
    /// The name of the startup disk in Finder. The app reads it once.
    static let startupName = startupDisk()?.name ?? "Macintosh HD"
}

extension VolumeInfo {
    /// Returns nil if `url` isn't the top folder of a disk.
    init?(at url: URL) {
        var url = url
        url.removeAllCachedResourceValues()
        guard let v = try? url.resourceValues(forKeys: [
            .isVolumeKey, .volumeLocalizedNameKey, .volumeTotalCapacityKey, .volumeAvailableCapacityKey,
        ]), v.isVolume == true, let total = v.volumeTotalCapacity,
            let available = v.volumeAvailableCapacity else { return nil }
        self.init(name: v.volumeLocalizedName ?? "Macintosh HD",
                  total: Int64(total), available: Int64(available))
        if url.path == "/" {
            systemVolumes = Self.systemVolumes(in: Self.mounts()).reduce(0) { $0 + Self.spaceUsed(at: $1) }
        }
    }
}

// MARK: - macOS volumes on the startup disk (ADR-0020)

extension VolumeInfo {
    struct Mount {
        let device: String
        let path: String

        /// The disk and volume of a device, so "/dev/disk3s1s1" gives "disk3" and "disk3s1".
        var parts: (disk: String, volume: String)? {
            guard let match = device.firstMatch(of: #/^/dev/(disk\d+)(s\d+)/#) else { return nil }
            return (String(match.1), String(match.1 + match.2))
        }
    }

    /// The paths of the macOS volumes that share the startup disk, each volume once. The
    /// scan covers the startup volume and its data volume, so this list leaves them out.
    static func systemVolumes(in mounts: [Mount]) -> [String] {
        guard let startup = mounts.first(where: { $0.path == "/" })?.parts else { return [] }
        var seen: Set<String> = [startup.volume]
        if let data = mounts.first(where: { $0.path == "/System/Volumes/Data" })?.parts { seen.insert(data.volume) }
        return mounts.filter { mount in
            guard let parts = mount.parts, parts.disk == startup.disk,
                  mount.path.hasPrefix("/System/Volumes/") || mount.path == "/Volumes/Recovery" else { return false }
            return seen.insert(parts.volume).inserted
        }.map(\.path)
    }

    private static func mounts() -> [Mount] {
        var list: UnsafeMutablePointer<statfs>?
        let count = getmntinfo_r_np(&list, MNT_NOWAIT)
        guard count > 0, let list else { return [] }
        defer { free(list) }
        func text<T>(_ field: T) -> String {
            withUnsafeBytes(of: field) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) }
        }
        return (0..<Int(count)).map { Mount(device: text(list[$0].f_mntfromname), path: text(list[$0].f_mntonname)) }
    }

    /// The space that one volume takes up, or 0 if macOS doesn't say.
    private static func spaceUsed(at path: String) -> Int64 {
        var request = attrlist()
        request.bitmapcount = u_short(ATTR_BIT_MAP_COUNT)
        request.volattr = attrgroup_t(ATTR_VOL_INFO) | attrgroup_t(ATTR_VOL_SPACEUSED)
        // The answer holds its own length in 4 bytes, and then the size.
        var answer = [UInt8](repeating: 0, count: 12)
        guard getattrlist(path, &request, &answer, answer.count, 0) == 0 else { return 0 }
        return answer.withUnsafeBytes { $0.loadUnaligned(fromByteOffset: 4, as: Int64.self) }
    }
}

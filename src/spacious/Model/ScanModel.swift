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
        case .custom: "folder"
        }
    }
}

enum ResultsMode: String, CaseIterable, Identifiable {
    case folders = "Folders"
    case files = "Largest Files"
    case suggestions = "Suggestions"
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
    private(set) var scannedFiles = 0
    private(set) var scannedBytes: Int64 = 0
    private(set) var currentPath = ""
    /// Folders that refused a read in the scan that produced `root`.
    private(set) var skippedFolders = 0
    /// The paths of those folders, up to `ScanProgress.skippedLimit`.
    private(set) var skippedList: [SkippedFolder] = []
    /// Used and Available, if the location is a whole disk.
    private(set) var disk: VolumeInfo?
    private(set) var startedAt: Date?
    private(set) var duration: TimeInterval = 0
    var mode: ResultsMode = .folders
    /// Direction of the last navigation, used to pick the push transition edge.
    private(set) var forward = true

    @ObservationIgnored private var scanTask: Task<Void, Never>?
    @ObservationIgnored private var pollTask: Task<Void, Never>?

    /// Sends one item to the Trash. Only tests replace it (ADR-0007).
    @ObservationIgnored private let moveItem: (URL) throws -> Void
    /// Reads the size of a disk, or nil for a folder. Only tests replace it.
    @ObservationIgnored private let readDisk: (URL) -> VolumeInfo?

    init(location: Location,
         moveItem: @escaping (URL) throws -> Void = {
             try FileManager.default.trashItem(at: $0, resultingItemURL: nil)
         },
         readDisk: @escaping (URL) -> VolumeInfo? = { VolumeInfo(at: $0) }) {
        self.location = location
        self.moveItem = moveItem
        self.readDisk = readDisk
    }

    var isScanning: Bool { phase == .scanning }

    func start() {
        cancel()
        let progress = ScanProgress()
        let scanner = DiskScanner(options: .current, progress: progress)
        let url = location.url
        scannedFiles = 0; scannedBytes = 0; currentPath = url.path
        startedAt = .now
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
                return (result, Task.isCancelled ? [] : Suggestions.find(in: result.node))
            }
            let (result, suggestions) = await withTaskCancellationHandler {
                await worker.value
            } onCancel: {
                worker.cancel()
            }
            guard let self, !Task.isCancelled else { return }
            self.pollTask?.cancel()
            self.duration = Date.now.timeIntervalSince(self.startedAt ?? .now)
            withAnimation(.smooth(duration: 0.45)) {
                self.disk = self.readDisk(url)
                self.accountForDisk(in: result.node)
                self.skippedFolders = progress.snapshot.skipped
                self.skippedList = progress.skippedList.sorted { $0.path < $1.path }
                self.root = result.node
                self.current = result.node
                self.largestFiles = result.largest
                self.suggestions = suggestions
                self.phase = .finished
            }
        }
    }

    func cancel() {
        scanTask?.cancel(); pollTask?.cancel()
        scanTask = nil; pollTask = nil
        if phase == .scanning {
            withAnimation(.smooth) { phase = root == nil ? .idle : .finished }
        }
    }

    // MARK: Navigation

    func open(_ node: FileNode) {
        guard node.canOpen else { return }
        forward = node.parent?.id == current?.id || !(current?.lineage.contains(node) ?? false)
        withAnimation(.smooth(duration: 0.35)) { current = node }
    }

    func goUp() {
        guard let parent = current?.parent else { return }
        forward = false
        withAnimation(.smooth(duration: 0.35)) { current = parent }
    }

    func reveal(_ urls: [URL]) {
        NSWorkspace.shared.activateFileViewerSelecting(urls)
    }

    // MARK: Trash

    /// Moves items to the Trash (recoverable) and updates the tree in place.
    func moveToTrash(_ items: [(url: URL, size: Int64)]) -> [String] {
        var failures: [String] = []
        for item in items {
            do {
                try moveItem(item.url)
                let path = item.url.path
                withAnimation(.smooth) {
                    root?.applyRemoval(ofPath: path, bytes: item.size)
                    largestFiles.removeAll { $0.url.path == path || $0.url.path.hasPrefix(path + "/") }
                    suggestions = Suggestions.removing(path, from: suggestions)
                }
            } catch {
                failures.append("\(item.url.lastPathComponent): \(error.localizedDescription)")
            }
        }
        // The Trash still takes up space, so Used stays until the user empties it.
        // If the disk is gone, the last figures stay.
        if let root, let last = disk {
            withAnimation(.smooth) {
                disk = readDisk(location.url) ?? last
                accountForDisk(in: root)
            }
        }
        return failures
    }

    private func accountForDisk(in root: FileNode) {
        if let disk { root.account(forUsed: disk.used, systemVolumes: disk.systemVolumes) }
    }
}

/// Keeps one ScanModel per sidebar location so results survive switching.
@MainActor
final class SessionStore {
    private var sessions: [Location: ScanModel] = [:]

    func session(for location: Location) -> ScanModel {
        if let existing = sessions[location] { return existing }
        let model = ScanModel(location: location)
        sessions[location] = model
        return model
    }
}

/// The space on one disk. Used holds files, Available holds none, and the two add
/// up to the total. Files that macOS can clear count as Used.
struct VolumeInfo {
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

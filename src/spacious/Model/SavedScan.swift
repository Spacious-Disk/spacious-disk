import CryptoKit
import Foundation

/// The results of one scan, as the app keeps them on this Mac (ADR-0028). The items form
/// a flat list with each parent before its children, so a deep tree needs no recursion.
struct SavedScan: Codable, Sendable {
    static let currentVersion = 1
    /// Smaller items join the aggregate entry of their folder, so the file stays small.
    static let minimumSize: Int64 = 1_000_000

    enum Kind: Int, Codable, Sendable { case folder, file, package, aggregate }

    struct Item: Codable, Sendable {
        /// The place of the parent in the list, or -1 for the top folder.
        let parent: Int
        let name: String
        let kind: Kind
        let size: Int64
        let itemCount: Int
        let modified: Date?
        let lastChange: Date?
    }

    var version = currentVersion
    let path: String
    let scannedAt: Date
    let duration: TimeInterval
    let disk: VolumeInfo?
    let skippedCount: Int
    let skipped: [SkippedFolder]
    let items: [Item]
    /// A file from before version 0.28.0 has none.
    var statistics: ScanStatistics?
    /// How many items the rules of the user left out (ADR-0037).
    var excluded: Int?

    /// Lists a tree without its small items and without the two special items of a disk.
    static func items(of root: FileNode, minimumSize: Int64 = minimumSize) -> [Item] {
        var items = [Item(parent: -1, name: root.name, kind: .folder, size: root.foundSize, itemCount: root.itemCount,
                          modified: root.modified, lastChange: root.lastChange)]
        var pending = [(folder: root, index: 0)]
        while let (folder, index) = pending.popLast() {
            var small = (size: Int64(0), items: 0, lastChange: Date?.none, isEmpty: true)
            for child in folder.children where !child.isUnknown && !child.isSystemVolumes {
                if child.isAggregate || child.size < minimumSize {
                    small = (small.size + child.size, small.items + child.itemCount,
                             FileNode.later(small.lastChange, child.lastChange), false)
                    continue
                }
                items.append(Item(parent: index, name: child.name,
                                  kind: child.isDirectory ? .folder : child.isPackage ? .package : .file,
                                  size: child.size, itemCount: child.itemCount,
                                  modified: child.modified, lastChange: child.lastChange))
                if child.isDirectory { pending.append((child, items.count - 1)) }
            }
            if !small.isEmpty {
                items.append(Item(parent: index, name: "Smaller items", kind: .aggregate, size: small.size,
                                  itemCount: small.items, modified: nil, lastChange: small.lastChange))
            }
        }
        return items
    }

    /// Builds the tree again. Returns nil for a damaged list.
    static func tree(of items: [Item], at path: String) -> FileNode? {
        guard let first = items.first, first.parent == -1 else { return nil }
        var urls = [URL(fileURLWithPath: path, isDirectory: true)]
        urls.reserveCapacity(items.count)
        for (index, item) in items.enumerated().dropFirst() {
            guard item.parent >= 0, item.parent < index, items[item.parent].kind == .folder else { return nil }
            let folder = urls[item.parent]
            switch item.kind {
            case .folder: urls.append(folder.appendingPathComponent(item.name, isDirectory: true))
            // Without `isDirectory`, Foundation looks at the disk for each entry.
            case .aggregate: urls.append(folder.appendingPathComponent(".spacious-aggregate", isDirectory: false))
            case .file, .package: urls.append(folder)
            }
        }
        // Each parent comes before its children, so the way back builds the children first.
        var children = [[FileNode]](repeating: [], count: items.count)
        for index in items.indices.reversed() {
            let item = items[index], url = urls[index]
            let node: FileNode
            switch item.kind {
            case .folder:
                node = FileNode(url: url, name: index == 0 ? nil : item.name, isDirectory: true, modified: item.modified,
                                lastChange: item.lastChange, size: item.size, itemCount: item.itemCount,
                                children: children[index].reversed())
                children[index] = []
            case .aggregate:
                node = FileNode(url: url, name: item.name, isDirectory: false, isAggregate: true, modified: nil,
                                lastChange: item.lastChange, size: item.size, itemCount: item.itemCount)
            case .file, .package:
                node = FileNode(in: url, name: item.name, isPackage: item.kind == .package, modified: item.modified,
                                lastChange: item.lastChange, size: item.size, itemCount: item.itemCount)
            }
            if index == 0 { return node }
            children[item.parent].append(node)
        }
        return nil
    }
}

/// Keeps the last scan of each location in a folder that only the user account can open.
struct ScanStore: Sendable {
    static let standard = ScanStore(folder: URL.applicationSupportDirectory
        .appendingPathComponent("Spacious Disk/Scans", isDirectory: true))

    let folder: URL
    /// One write at a time, in the order of the requests.
    static let queue = DispatchQueue(label: "spacious.scan-store", qos: .utility)

    /// False while the setting is off. An external disk has no saved scan, because another
    /// disk can take its name.
    static func keeps(_ path: String,
                      isOn: Bool = UserDefaults.standard.object(forKey: SettingsKey.keepResults) as? Bool ?? true) -> Bool {
        isOn && !path.hasPrefix("/Volumes/")
    }

    /// The name of the file is a digest, so a long path or a slash does no harm.
    func file(for path: String) -> URL {
        let digest = SHA256.hash(data: Data(path.utf8)).map { String(format: "%02x", $0) }.joined()
        return folder.appendingPathComponent(digest + ".plist")
    }

    func save(_ scan: SavedScan) throws {
        let data = try Self.encode(scan)
        try Self.queue.sync { try write(data, to: file(for: scan.path)) }
    }

    static func encode(_ scan: SavedScan) throws -> Data {
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .binary
        return try encoder.encode(scan)
    }

    /// Only the user account can open the file and the folders above it.
    func write(_ data: Data, to target: URL) throws {
        let manager = FileManager.default
        try manager.createDirectory(at: target.deletingLastPathComponent(), withIntermediateDirectories: true,
                                    attributes: [.posixPermissions: 0o700])
        try data.write(to: target, options: .atomic)
        try manager.setAttributes([.posixPermissions: 0o600], ofItemAtPath: target.path)
    }

    /// Returns nil for no file, a damaged one, or a format that this version doesn't know.
    func load(_ path: String) -> SavedScan? { Self.read(file(for: path), path: path) }

    static func read(_ file: URL, path: String) -> SavedScan? {
        guard let data = try? Data(contentsOf: file),
              let scan = try? PropertyListDecoder().decode(SavedScan.self, from: data),
              scan.version == SavedScan.currentVersion, scan.path == path else { return nil }
        return scan
    }

    /// Moves every saved scan to the Trash. The app deletes no file outright.
    func discard(move: (URL) throws -> Void = { try FileManager.default.trashItem(at: $0, resultingItemURL: nil) }) throws {
        try Self.queue.sync {
            if FileManager.default.fileExists(atPath: folder.path) { try move(folder) }
        }
    }
}

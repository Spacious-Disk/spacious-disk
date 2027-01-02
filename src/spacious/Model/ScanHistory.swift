import Foundation

/// The earlier scans of each location (ADR-0036).
extension ScanStore {
    static let historyLimit = 10

    /// One scan in the history. The index lists these, so the app reads no scan for a chart.
    struct Entry: Codable, Identifiable, Hashable, Sendable {
        /// The number of the file that holds the scan.
        let slot: Int
        let date: Date
        let size: Int64
        let itemCount: Int
        var id: Date { date }
    }

    func historyFolder(for path: String) -> URL {
        folder.appendingPathComponent("History", isDirectory: true)
            .appendingPathComponent(file(for: path).deletingPathExtension().lastPathComponent, isDirectory: true)
    }

    private func index(for path: String) -> URL { historyFolder(for: path).appendingPathComponent("index.plist") }
    private func file(for entry: Entry, of path: String) -> URL {
        historyFolder(for: path).appendingPathComponent("\(entry.slot).plist")
    }

    /// Oldest first.
    func history(of path: String) -> [Entry] {
        guard let data = try? Data(contentsOf: index(for: path)),
              let entries = try? PropertyListDecoder().decode([Entry].self, from: data) else { return [] }
        return entries.filter { (0..<Self.historyLimit).contains($0.slot) }.sorted { $0.date < $1.date }
    }

    /// Adds a scan. A full history gives up the scan whose neighbours are closest in time,
    /// and the new scan overwrites its file. The first scan stays.
    func record(_ scan: SavedScan) throws {
        let data = try Self.encode(scan)
        try Self.queue.sync {
            var entries = history(of: scan.path).filter { $0.date != scan.scannedAt }
            let used = Set(entries.map(\.slot))
            var slot = (0..<Self.historyLimit).first { !used.contains($0) }
            if slot == nil {
                let dates = entries.map(\.date) + [scan.scannedAt]
                let crowded = entries.indices.dropFirst().min {
                    dates[$0 + 1].timeIntervalSince(dates[$0 - 1]) < dates[$1 + 1].timeIntervalSince(dates[$1 - 1])
                }
                slot = crowded.map { entries.remove(at: $0).slot }
            }
            let entry = Entry(slot: slot ?? 0, date: scan.scannedAt, size: scan.items.first?.size ?? 0,
                              itemCount: scan.items.first?.itemCount ?? 0)
            entries.append(entry)
            let encoder = PropertyListEncoder()
            encoder.outputFormat = .binary
            try write(data, to: file(for: entry, of: scan.path))
            try write(encoder.encode(entries), to: index(for: scan.path))
        }
    }

    /// Returns nil if the file now holds another scan.
    func load(_ entry: Entry, of path: String) -> SavedScan? {
        guard let scan = Self.read(file(for: entry, of: path), path: path), scan.scannedAt == entry.date else { return nil }
        return scan
    }
}

/// One difference between two scans of the same folder (ADR-0036).
struct ScanChange: Identifiable, Hashable, Sendable {
    enum Kind: String, Sendable {
        case added = "New"
        case grown = "Grown"
        case shrunk = "Shrunk"
        case removed = "Gone"
        /// The sum of the changes in a folder that are too small for a line each.
        case smaller = "Small items"
    }

    let path: String
    let name: String
    let kind: Kind
    let isDirectory: Bool
    let before: Int64
    let after: Int64
    var id: String { path + kind.rawValue }
    var change: Int64 { after - before }

    /// The changes of at least `minimum` bytes, biggest first. A folder in both scans gives
    /// the changes inside it instead of a line of its own.
    static func find(from old: FileNode, to new: FileNode, minimum: Int64) -> [ScanChange] {
        var changes: [ScanChange] = []
        func add(_ node: FileNode, _ kind: Kind, before: Int64, after: Int64) -> Bool {
            guard abs(after - before) >= minimum else { return false }
            changes.append(ScanChange(path: node.url.path, name: node.name, kind: kind, isDirectory: node.isDirectory,
                                      before: before, after: after))
            return true
        }
        var pending = [(old, new)]
        while let (old, new) = pending.popLast() {
            var before: [String: FileNode] = [:]
            var foldedBefore: Int64 = 0
            for child in old.children {
                if child.isItem { before[child.name] = child } else if child.isAggregate { foldedBefore += child.size }
            }
            let foldedAfter = new.children.filter(\.isAggregate).reduce(Int64(0)) { $0 + $1.size }
            /// What the lines for this folder and the folders inside it cover.
            var covered: Int64 = 0
            for child in new.children where child.isItem {
                if let earlier = before.removeValue(forKey: child.name) {
                    let change = child.size - earlier.size
                    if child.isDirectory, earlier.isDirectory {
                        pending.append((earlier, child))
                        covered += change
                    } else if add(child, change > 0 ? .grown : .shrunk, before: earlier.size, after: child.size) {
                        covered += change
                    }
                } else if child.size / 10 > foldedBefore, add(child, .added, before: 0, after: child.size) {
                    covered += child.size
                }
            }
            // An item that the new scan folded away is smaller, not gone.
            for gone in before.values where gone.size > foldedAfter {
                if add(gone, .removed, before: gone.size, after: 0) { covered -= gone.size }
            }
            _ = add(new, .smaller, before: old.foundSize + covered, after: new.foundSize)
        }
        return changes.sorted { (abs($0.change), $1.path) > (abs($1.change), $0.path) }
    }
}

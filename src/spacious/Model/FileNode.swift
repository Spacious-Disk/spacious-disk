import Foundation
import Observation

/// One item in the scanned tree. Children are kept sorted biggest-first.
/// To keep memory bounded on whole-disk scans, each folder keeps only its
/// largest `childLimit` children; the rest are folded into one aggregate node.
@Observable
final class FileNode: Identifiable, Hashable, @unchecked Sendable {
    let id = UUID()
    /// The item's own URL, or the URL of its folder. A URL for each file took most of the
    /// memory of a scan, so the files in one folder share one (ADR-0019).
    private let base: URL
    private let sharesBase: Bool
    let name: String
    let isDirectory: Bool
    let isPackage: Bool
    let isAggregate: Bool
    /// Used space on a disk that the scan can't link to a file (ADR-0017).
    let isUnknown: Bool
    /// Space on the hidden macOS volumes, which share the startup disk (ADR-0020).
    let isSystemVolumes: Bool
    let modified: Date?
    /// The latest change of this item or of anything inside it, folded items included.
    let lastChange: Date?
    var size: Int64
    var itemCount: Int
    var children: [FileNode]
    @ObservationIgnored weak var parent: FileNode?

    var url: URL {
        sharesBase ? base.appendingPathComponent(name, isDirectory: isPackage) : base
    }

    /// A file or a package, which the scan names by its folder.
    convenience init(in folder: URL, name: String, isPackage: Bool = false, modified: Date?,
                     lastChange: Date? = nil, size: Int64, itemCount: Int) {
        self.init(url: folder, sharesBase: true, name: name, isDirectory: false, isPackage: isPackage,
                  modified: modified, lastChange: lastChange, size: size, itemCount: itemCount)
    }

    init(url: URL, sharesBase: Bool = false, name: String? = nil, isDirectory: Bool, isPackage: Bool = false,
         isAggregate: Bool = false, isUnknown: Bool = false, isSystemVolumes: Bool = false,
         modified: Date?, lastChange: Date? = nil, size: Int64, itemCount: Int,
         children: [FileNode] = []) {
        self.base = url
        self.sharesBase = sharesBase
        self.name = name ?? (url.path == "/" ? VolumeInfo.startupName : url.lastPathComponent)
        self.isDirectory = isDirectory
        self.isPackage = isPackage
        self.isAggregate = isAggregate
        self.isUnknown = isUnknown
        self.isSystemVolumes = isSystemVolumes
        self.modified = modified
        self.lastChange = children.reduce(Self.later(modified, lastChange)) { Self.later($0, $1.lastChange) }
        self.size = size
        self.itemCount = itemCount
        self.children = children
        for child in children { child.parent = self }
    }

    static func later(_ a: Date?, _ b: Date?) -> Date? {
        guard let a, let b else { return a ?? b }
        return max(a, b)
    }

    /// True for a real file or folder, which the user can show, preview, or remove.
    var isItem: Bool { !isAggregate && !isUnknown && !isSystemVolumes }
    var canOpen: Bool { isDirectory && isItem && !children.isEmpty }

    /// Ancestors from the scan root down to (and including) this node.
    var lineage: [FileNode] {
        var chain: [FileNode] = [self]
        var cursor = parent
        while let node = cursor { chain.insert(node, at: 0); cursor = node.parent }
        return chain
    }

    func fraction(of total: Int64) -> Double {
        total > 0 ? Double(size) / Double(total) : 0
    }

    /// Updates sizes after `path` (size `bytes`) has been moved to the Trash.
    /// Walks down from this node to the item, drops it, and lowers the size and
    /// item count of every folder above it. If the item sits in an aggregate
    /// entry, that entry shrinks instead. Returns the number of items removed,
    /// or nil for no change.
    ///
    /// The path must come from this scan and still be in it. A folder with an
    /// aggregate entry can't tell an unknown path from a folded one.
    @discardableResult
    func applyRemoval(ofPath path: String, bytes: Int64) -> Int? {
        guard isDirectory, path != url.path else { return nil }
        let removed: Int
        if let index = children.firstIndex(where: { $0.contains(path: path) }) {
            let child = children[index]
            if child.url.path == path {
                children.remove(at: index)
                removed = child.itemCount
            } else {
                guard let count = child.applyRemoval(ofPath: path, bytes: bytes) else { return nil }
                removed = count
                // The child shrank, so its rank may change. The aggregate stays last.
                rankChildren()
            }
        } else if let index = children.firstIndex(where: \.isAggregate) {
            let aggregate = children[index]
            removed = 1
            aggregate.size = max(0, aggregate.size - bytes)
            aggregate.itemCount -= removed
            if aggregate.itemCount <= 0 { children.remove(at: index) }
        } else {
            return nil
        }
        size = max(0, size - bytes)
        itemCount = max(0, itemCount - removed)
        return removed
    }

    /// The size of the files and folders, without the two special items of a disk.
    var foundSize: Int64 {
        children.reduce(Int64(0)) { $0 + ($1.isUnknown || $1.isSystemVolumes ? 0 : $1.size) }
    }

    /// Changes the size and the item count of this item and of every folder above it.
    func grow(by bytes: Int64, items: Int) {
        for node in lineage {
            node.size = max(0, node.size + bytes)
            node.itemCount = max(0, node.itemCount + items)
        }
        for folder in lineage.dropLast() { folder.rankChildren() }
    }

    /// Takes over the contents of a newer scan of the same folder.
    func replaceContents(with newer: FileNode) {
        children = newer.children
        for child in children { child.parent = self }
        grow(by: newer.size - size, items: newer.itemCount - itemCount)
    }

    /// Makes the children of a disk add up to `used`. One item holds the macOS volumes,
    /// and another holds the rest of the gap. If the found files add up to more than
    /// `used`, there is no gap to show.
    func account(forUsed used: Int64, systemVolumes: Int64 = 0) {
        let found = foundSize
        let gap = max(0, used - found)
        let volumes = min(gap, systemVolumes)
        setSize(volumes, of: \.isSystemVolumes) {
            FileNode(url: url.appendingPathComponent(".spacious-system-volumes"), name: "macOS system volumes",
                     isDirectory: false, isSystemVolumes: true, modified: nil, size: volumes, itemCount: 0)
        }
        setSize(gap - volumes, of: \.isUnknown) {
            FileNode(url: url.appendingPathComponent(".spacious-unknown"), name: "No permission or unidentified",
                     isDirectory: false, isUnknown: true, modified: nil, size: gap - volumes, itemCount: 0)
        }
        size = max(used, found)
        rankChildren()
    }

    /// Updates the child of one kind, adds it if it is new, or drops it at size 0.
    private func setSize(_ size: Int64, of kind: (FileNode) -> Bool, make: () -> FileNode) {
        if size <= 0 {
            children.removeAll(where: kind)
        } else if let node = children.first(where: kind) {
            node.size = size
        } else {
            let node = make()
            node.parent = self
            children.append(node)
        }
    }

    /// Biggest first, with the aggregate entry last.
    private func rankChildren() {
        children.sort { a, b in
            a.isAggregate != b.isAggregate ? b.isAggregate : a.size > b.size
        }
    }

    func contains(path: String) -> Bool {
        guard isItem else { return false }
        let mine = url.path
        if path == mine { return true }
        return path.hasPrefix(mine.hasSuffix("/") ? mine : mine + "/")
    }

    /// The item at `path`, if this tree still holds it.
    func node(at path: String) -> FileNode? {
        var current = self
        while current.url.path != path {
            guard let next = current.children.first(where: { $0.contains(path: path) }) else { return nil }
            current = next
        }
        return current
    }

    /// The biggest files and packages in this tree. A folder is never smaller than its
    /// items, so the search leaves out each folder that can't hold one of them.
    func largestFiles(limit: Int) -> [LargeFile] {
        var found: [FileNode] = []
        var floor: Int64 = 0
        func trim() { found = Array(found.sorted { $0.size > $1.size }.prefix(limit)) }

        var pending = [self]
        while let folder = pending.popLast() {
            for child in folder.children where child.isItem && child.size > floor {
                if child.isDirectory { pending.append(child) } else { found.append(child) }
            }
            if found.count > 2 * limit + 100 {
                trim()
                floor = found.last?.size ?? 0
            }
        }
        trim()
        return found.map { LargeFile(url: $0.url, size: $0.size, modified: $0.modified, isPackage: $0.isPackage) }
    }

    static func == (lhs: FileNode, rhs: FileNode) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

struct LargeFile: Identifiable, Hashable, Sendable {
    let url: URL
    let size: Int64
    let modified: Date?
    let isPackage: Bool
    var id: String { url.path }
    var name: String { url.lastPathComponent }
    var location: String {
        url.deletingLastPathComponent().path
            .replacingOccurrences(of: FileManager.default.homeDirectoryForCurrentUser.path, with: "~")
    }
}

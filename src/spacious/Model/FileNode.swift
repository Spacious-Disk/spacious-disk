import Foundation
import Observation

/// One item in the scanned tree. Children are kept sorted biggest-first.
/// To keep memory bounded on whole-disk scans, each folder keeps only its
/// largest `childLimit` children; the rest are folded into one aggregate node.
@Observable
final class FileNode: Identifiable, Hashable, @unchecked Sendable {
    let id = UUID()
    let url: URL
    let name: String
    let isDirectory: Bool
    let isPackage: Bool
    let isAggregate: Bool
    let modified: Date?
    /// The latest change of this item or of anything inside it, folded items included.
    let lastChange: Date?
    var size: Int64
    var itemCount: Int
    var children: [FileNode]
    @ObservationIgnored weak var parent: FileNode?

    init(url: URL, name: String? = nil, isDirectory: Bool, isPackage: Bool = false,
         isAggregate: Bool = false, modified: Date?, lastChange: Date? = nil, size: Int64, itemCount: Int,
         children: [FileNode] = []) {
        self.url = url
        self.name = name ?? (url.path == "/" ? "Macintosh HD" : url.lastPathComponent)
        self.isDirectory = isDirectory
        self.isPackage = isPackage
        self.isAggregate = isAggregate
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

    var canOpen: Bool { isDirectory && !isAggregate && !children.isEmpty }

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
    /// aggregate entry can't tell an unknown path from a folded one. The root's
    /// own path can't confirm it either, because macOS lists children under the
    /// resolved path of a link such as /var or /tmp.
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
                children.sort { a, b in
                    a.isAggregate != b.isAggregate ? b.isAggregate : a.size > b.size
                }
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

    func contains(path: String) -> Bool {
        guard !isAggregate else { return false }
        let mine = url.path
        if path == mine { return true }
        return path.hasPrefix(mine.hasSuffix("/") ? mine : mine + "/")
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

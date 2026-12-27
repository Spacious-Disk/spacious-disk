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
    var size: Int64
    var itemCount: Int
    var children: [FileNode]
    @ObservationIgnored weak var parent: FileNode?

    init(url: URL, name: String? = nil, isDirectory: Bool, isPackage: Bool = false,
         isAggregate: Bool = false, modified: Date?, size: Int64, itemCount: Int,
         children: [FileNode] = []) {
        self.url = url
        self.name = name ?? (url.path == "/" ? "Macintosh HD" : url.lastPathComponent)
        self.isDirectory = isDirectory
        self.isPackage = isPackage
        self.isAggregate = isAggregate
        self.modified = modified
        self.size = size
        self.itemCount = itemCount
        self.children = children
        for child in children { child.parent = self }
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
    /// Walks down from this node, subtracting from every ancestor, and drops
    /// the node itself if it is still present in the tree.
    func applyRemoval(ofPath path: String, bytes: Int64) {
        size = max(0, size - bytes)
        guard let index = children.firstIndex(where: { $0.contains(path: path) }) else { return }
        let child = children[index]
        if child.url.path == path {
            children.remove(at: index)
            itemCount = max(0, itemCount - max(1, child.itemCount))
        } else {
            child.applyRemoval(ofPath: path, bytes: bytes)
        }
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

import Foundation

/// Finds large items that people often remove, from the results of a scan.
/// The app only lists them. The user picks each item that goes to the Trash.
enum Suggestions {
    enum Kind: String, CaseIterable {
        case caches, downloads, xcode, backups, nodeModules
    }

    struct Group: Identifiable {
        let kind: Kind
        let items: [FileNode]
        var id: Kind { kind }
        var size: Int64 { items.reduce(0) { $0 + $1.size } }
    }

    static let minimumSize: Int64 = 50_000_000
    static let downloadAge: TimeInterval = 180 * 86_400

    static func find(
        in root: FileNode,
        home: URL = FileManager.default.homeDirectoryForCurrentUser,
        now: Date = .now,
        added: (URL) -> Date? = { try? $0.resourceValues(forKeys: [.addedToDirectoryDateKey]).addedToDirectoryDate },
        exists: (URL) -> Bool = { FileManager.default.fileExists(atPath: $0.path) }
    ) -> [Group] {
        func large(in folder: String) -> [FileNode] {
            (node(at: home.path + folder, under: root)?.children ?? [])
                .filter { !$0.isAggregate && $0.size >= minimumSize }
        }

        // A download can keep the date that its server gave it, so the date when
        // it arrived counts too.
        let downloads = large(in: "/Downloads").filter { item in
            guard let newest = [item.modified, added(item.url)].compactMap({ $0 }).max() else { return false }
            return now.timeIntervalSince(newest) >= downloadAge
        }
        let taken = Set(downloads.map(\.url.path))

        return [
            Group(kind: .caches, items: large(in: "/Library/Caches")),
            Group(kind: .downloads, items: downloads),
            Group(kind: .xcode, items: large(in: "/Library/Developer/Xcode/DerivedData")),
            Group(kind: .backups, items: large(in: "/Library/Application Support/MobileSync/Backup")),
            Group(kind: .nodeModules, items: nodeModules(in: root, home: home, skipping: taken, exists: exists)),
        ]
        .filter { !$0.items.isEmpty }
        .sorted { $0.size > $1.size }
    }

    /// The groups after `path` moved to the Trash.
    static func removing(_ path: String, from groups: [Group]) -> [Group] {
        groups.map { group in
            Group(kind: group.kind, items: group.items.filter {
                $0.url.path != path && !$0.url.path.hasPrefix(path + "/")
            })
        }
        .filter { !$0.items.isEmpty }
    }

    /// Folders that `npm install` can bring back: those with a `package.json`
    /// beside them. Hidden folders, apps, and ~/Library hold installed tools,
    /// and a removal there would break a tool.
    private static func nodeModules(in root: FileNode, home: URL, skipping taken: Set<String>,
                                    exists: (URL) -> Bool) -> [FileNode] {
        let library = home.path + "/Library"
        guard !(root.url.path + "/").hasPrefix(library + "/") else { return [] }
        var found: [FileNode] = []
        var pending = [node(at: home.path, under: root) ?? root]
        while let folder = pending.popLast() {
            for child in folder.children where child.isDirectory && child.size >= minimumSize {
                let path = child.url.path
                if child.name == "node_modules" {
                    if exists(folder.url.appendingPathComponent("package.json")) { found.append(child) }
                } else if !child.name.hasPrefix("."), child.url.pathExtension != "app",
                          path != library, !taken.contains(path) {
                    pending.append(child)
                }
            }
        }
        return found.sorted { $0.size > $1.size }
    }

    /// The folder at `path`, if the scan covers it.
    private static func node(at path: String, under root: FileNode) -> FileNode? {
        var current = root
        while current.url.path != path {
            guard let next = current.children.first(where: { $0.contains(path: path) }) else { return nil }
            current = next
        }
        return current
    }
}

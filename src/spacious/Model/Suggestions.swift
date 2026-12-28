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
            guard let newest = FileNode.later(item.lastChange, added(item.url)) else { return false }
            return now.timeIntervalSince(newest) >= downloadAge
        }
        let taken = Set(downloads.map(\.url.path))

        return [
            Group(kind: .caches, items: large(in: "/Library/Caches").filter { !holdsWork($0) }),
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

    /// JetBrains IDEs and Android Studio keep Local History in their caches, and
    /// nothing can build it again.
    private static func holdsWork(_ cache: FileNode) -> Bool {
        cache.name == "JetBrains" || cache.children.contains { $0.name.hasPrefix("AndroidStudio") }
    }

    private static let lockFiles = [
        "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lock", "bun.lockb",
    ]

    /// Folders that a package manager can bring back: those with a `package.json`
    /// and a lock file beside them. An installed tool has no lock file as a rule.
    /// Hidden folders, apps, and ~/Library hold installed tools too, and a removal
    /// there would break a tool.
    private static func nodeModules(in root: FileNode, home: URL, skipping taken: Set<String>,
                                    exists: (URL) -> Bool) -> [FileNode] {
        let library = home.path + "/Library"
        guard !(root.url.path + "/").hasPrefix(library + "/"),
              !root.url.pathComponents.contains(where: { $0.hasPrefix(".") || $0.hasSuffix(".app") }) else { return [] }
        var found: [FileNode] = []
        var pending = [node(at: home.path, under: root) ?? root]
        while let folder = pending.popLast() {
            for child in folder.children where child.isDirectory && child.size >= minimumSize {
                let path = child.url.path
                if path == library || taken.contains(path) { continue }
                if child.name == "node_modules" {
                    if exists(folder.url.appendingPathComponent("package.json")),
                       lockFiles.contains(where: { exists(folder.url.appendingPathComponent($0)) }) {
                        found.append(child)
                    }
                } else if !child.name.hasPrefix("."), child.url.pathExtension != "app" {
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

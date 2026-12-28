import Foundation
import Testing
@testable import Spacious

@Suite("Suggestions")
struct SuggestionsTests {
    private static let mb: Int64 = 1_000_000
    private let home = URL(fileURLWithPath: "/Users/someone")
    private let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func daysAgo(_ days: Double) -> Date { now.addingTimeInterval(-days * 86_400) }

    /// Builds a made-up tree from paths. No test reads the disk.
    private func tree(_ root: String, _ files: [(path: String, megabytes: Int64, age: Double)]) -> FileNode {
        func build(_ path: String) -> FileNode {
            let prefix = path == "/" ? "/" : path + "/"
            var children: [FileNode] = []
            let names = Set(files.filter { $0.path.hasPrefix(prefix) }
                .map { String($0.path.dropFirst(prefix.count).split(separator: "/")[0]) })
            for name in names {
                if let file = files.first(where: { $0.path == prefix + name }) {
                    children.append(FileNode(url: URL(fileURLWithPath: file.path), isDirectory: false,
                                             modified: daysAgo(file.age), size: file.megabytes * Self.mb, itemCount: 1))
                } else {
                    children.append(build(prefix + name))
                }
            }
            children.sort { $0.size > $1.size }
            return FileNode(url: URL(fileURLWithPath: path), isDirectory: true, modified: daysAgo(900),
                            size: children.reduce(0) { $0 + $1.size }, itemCount: files.count, children: children)
        }
        return build(root)
    }

    private func find(_ root: FileNode, added: @escaping (URL) -> Date? = { _ in nil },
                      missing: Set<String> = []) -> [Suggestions.Group] {
        // Every folder holds package.json and package-lock.json, except the missing ones.
        Suggestions.find(in: root, home: home, now: now, added: added, exists: { url in
            ["package.json", "package-lock.json"].contains(url.lastPathComponent) && !missing.contains(url.path)
        })
    }

    private func summary(_ groups: [Suggestions.Group]) -> [String] {
        groups.map { "\($0.kind): \($0.items.map(\.name).joined(separator: ", "))" }
    }

    private let full: [(path: String, megabytes: Int64, age: Double)] = [
        ("/Users/someone/Library/Caches/com.example.app/data", 300, 1),
        ("/Users/someone/Downloads/old.dmg", 200, 400),
        ("/Users/someone/Library/Developer/Xcode/DerivedData/App-abc/build", 900, 1),
        ("/Users/someone/Library/Application Support/MobileSync/Backup/0001/data", 700, 30),
        ("/Users/someone/code/site/node_modules/pkg/index.js", 100, 1),
    ]

    // MARK: AC-1 Groups

    @Test("Each item lands in its group, and the biggest group comes first")
    func fiveGroups() {
        let groups = find(tree("/Users/someone", full))
        #expect(summary(groups) == [
            "xcode: App-abc", "backups: 0001", "caches: com.example.app", "downloads: old.dmg",
            "nodeModules: node_modules",
        ])
        #expect(groups.map(\.size) == [900, 700, 300, 200, 100].map { $0 * Self.mb })
    }

    // MARK: AC-2 Limits

    @Test("Items under 50 MB stay out")
    func smallItems() {
        let small = full.map { (path: $0.path, megabytes: Int64(49), age: $0.age) }
        #expect(find(tree("/Users/someone", small)).isEmpty)
    }

    @Test("A download needs 180 days since its last change and since it arrived")
    func downloadAge() {
        let root = tree("/Users/someone", [
            ("/Users/someone/Downloads/new.dmg", 200, 10),
            ("/Users/someone/Downloads/old-date.dmg", 200, 900),
            ("/Users/someone/Downloads/old.dmg", 200, 181),
        ])
        let groups = find(root, added: { $0.lastPathComponent == "old-date.dmg" ? daysAgo(2) : daysAgo(500) })
        #expect(summary(groups) == ["downloads: old.dmg"])
    }

    @Test("A node_modules folder counts only where npm can bring it back")
    func nodeModules() {
        let root = tree("/Users/someone", [
            ("/Users/someone/code/a/node_modules/b/node_modules/c.js", 100, 1),
            ("/Users/someone/lib/node_modules/npm/node_modules/x.js", 100, 1),
            ("/Users/someone/.vscode/extensions/e/node_modules/x.js", 100, 1),
            ("/Users/someone/Apps/Tool.app/Contents/app/node_modules/x.js", 100, 1),
            ("/Users/someone/Library/Thing/node_modules/x.js", 100, 1),
        ])
        let groups = find(root, missing: ["/Users/someone/lib/package.json"])
        #expect(groups.flatMap(\.items).map(\.url.path) == ["/Users/someone/code/a/node_modules"])
    }

    @Test("A tool without a lock file, and a scan inside a hidden folder or an app, give nothing")
    func installedTools() {
        let tool = tree("/Users/someone", [("/Users/someone/tool/node_modules/x.js", 100, 1)])
        #expect(find(tool).count == 1)
        #expect(find(tool, missing: ["/Users/someone/tool/package-lock.json"]).isEmpty)

        for root in ["/Users/someone/.vscode/extensions", "/Applications/Tool.app/Contents"] {
            #expect(find(tree(root, [(root + "/e/node_modules/x.js", 100, 1)])).isEmpty)
        }
    }

    @Test("A folder with a recent change deep inside is not an old download")
    func deepChange() {
        let root = tree("/Users/someone", [
            ("/Users/someone/Downloads/project/assets.bin", 200, 900),
            ("/Users/someone/Downloads/project/src/main.swift", 1, 1),
        ])
        #expect(find(root, added: { _ in daysAgo(900) }).isEmpty)
    }

    @Test("A node_modules folder in an old download counts in one group")
    func oneGroupEach() {
        let root = tree("/Users/someone", [("/Users/someone/Downloads/node_modules/x.js", 200, 900)])
        #expect(summary(find(root)) == ["downloads: node_modules"])
    }

    @Test("Caches that hold work which nothing rebuilds stay out")
    func unsafeCaches() {
        let caches = "/Users/someone/Library/Caches/"
        let root = tree("/Users/someone", [
            (caches + "JetBrains/IDE/LocalHistory/x", 300, 1),
            (caches + "Google/AndroidStudio2026/LocalHistory/x", 300, 1),
            (caches + "com.example.app/x", 300, 1),
        ])
        #expect(summary(find(root)) == ["caches: com.example.app"])
    }

    // MARK: AC-3 Other locations

    @Test("A scan of the whole disk looks in the user's home folder only")
    func wholeDisk() {
        let root = tree("/", full + [
            ("/opt/tool/node_modules/x.js", 500, 1),
            ("/Users/other/Downloads/old.dmg", 500, 900),
        ])
        #expect(summary(find(root)) == summary(find(tree("/Users/someone", full))))
    }

    @Test("A scan of one folder finds the groups that it covers")
    func oneFolder() {
        #expect(summary(find(tree("/Users/someone/Downloads", full))) == ["downloads: old.dmg"])
        #expect(summary(find(tree("/Users/someone/code/site", full))) == ["nodeModules: node_modules"])
        #expect(find(tree("/Users/someone/Library/Caches/com.example.app", full)).isEmpty)
    }

    // MARK: Removal

    @Test("A removal drops the item, everything inside it, and an empty group")
    func removal() {
        let groups = find(tree("/Users/someone", full))
        let site = Suggestions.removing("/Users/someone/code/site", from: groups)
        #expect(site.map(\.kind) == [.xcode, .backups, .caches, .downloads])
        #expect(Suggestions.removing("/Users/someone/Downloads/old", from: groups).count == 5)
    }

    @MainActor
    @Test("A scan offers suggestions, and a move to the Trash removes them")
    func modelRemoval() async throws {
        let temp = try TempFolder()
        try temp.file("site/package.json")
        try temp.file("site/yarn.lock")
        try temp.file("site/node_modules/pkg.bin", kilobytes: 52_000)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        let item = try #require(model.suggestions.first?.items.first)
        #expect(item.name == "node_modules")

        #expect(model.moveToTrash([(url: item.url, size: item.size)]).isEmpty)
        #expect(model.suggestions.isEmpty)
        #expect(model.root?.size == 8192)
    }
}

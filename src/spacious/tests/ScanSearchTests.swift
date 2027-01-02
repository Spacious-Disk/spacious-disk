import Foundation
import Testing
@testable import Spacious

@Suite("Scan search") struct ScanSearchTests {
    private func file(_ folder: String, _ name: String, _ size: Int64, days: Double = 1) -> FileNode {
        FileNode(in: URL(fileURLWithPath: folder, isDirectory: true), name: name,
                 modified: Date.now.addingTimeInterval(-days * 86_400), size: size, itemCount: 1)
    }
    private func folder(_ path: String, _ children: [FileNode]) -> FileNode {
        FileNode(url: URL(fileURLWithPath: path, isDirectory: true), isDirectory: true, modified: nil,
                 size: children.reduce(0) { $0 + $1.size }, itemCount: children.count, children: children)
    }
    private func tree() -> FileNode {
        let small = FileNode(url: URL(fileURLWithPath: "/t/Films/.spacious-aggregate"), name: "7 smaller items", isDirectory: false,
                             isAggregate: true, modified: nil, size: 70, itemCount: 7)
        return folder("/t", [
            folder("/t/Films", [file("/t/Films", "Été 2024.mov", 5_000_000, days: 500), file("/t/Films", "notes.txt", 900), small]),
            folder("/t/Film stills", [file("/t/Film stills", "film-01.png", 2_000_000)]),
            file("/t", "backup.tar.gz", 3_000_000, days: 800),
        ])
    }
    private func names(_ search: ScanSearch) throws -> [String] {
        try search.run(on: ScanSearch.Index(of: tree())).hits.map(\.name)
    }

    @Test("Plain text finds files and folders, biggest first") func text() throws {
        #expect(try names(ScanSearch(text: "film")) == ["Films", "Film stills", "film-01.png"])
        #expect(try names(ScanSearch(text: "ete")) == ["Été 2024.mov"])
        #expect(try names(ScanSearch(text: "nothing")) == [])
    }

    @Test("Wildcards cover the whole name, and a semicolon adds a pattern") func wildcards() throws {
        #expect(try names(ScanSearch(text: "*.mov; *.PNG", pattern: .wildcard)) == ["Été 2024.mov", "film-01.png"])
        #expect(try names(ScanSearch(text: "film-0?.png", pattern: .wildcard)) == ["film-01.png"])
        #expect(try names(ScanSearch(text: "film", pattern: .wildcard)) == [])
        #expect(try names(ScanSearch(text: "(a", pattern: .wildcard)) == [])
    }

    @Test("A regular expression, and one that is not valid") func expression() throws {
        #expect(try names(ScanSearch(text: #"\d{4}|\.gz$"#, pattern: .regex)) == ["Été 2024.mov", "backup.tar.gz"])
        #expect(throws: ScanSearch.InvalidPattern.self) { try names(ScanSearch(text: "(a", pattern: .regex)) }
    }

    @Test("Items, size, kind, and age narrow the search") func narrow() throws {
        #expect(try names(ScanSearch(text: "film", items: .folders)) == ["Films", "Film stills"])
        #expect(try names(ScanSearch(text: "film", items: .files)) == ["film-01.png"])
        #expect(try names(ScanSearch(items: .files, size: .mb1)) == ["Été 2024.mov", "backup.tar.gz", "film-01.png"])
        #expect(try names(ScanSearch(kind: .video)) == ["Été 2024.mov"])
        #expect(try names(ScanSearch(items: .files, age: .twoYears)) == ["backup.tar.gz"])
        #expect(!ScanSearch().isOn)
        #expect(!ScanSearch(text: "  ").isOn)
    }

    @Test("A slash searches the path") func path() throws {
        #expect(try names(ScanSearch(text: "films/")) == ["Été 2024.mov", "notes.txt"])
    }

    @Test("The index counts the folded items, and the list has a limit") func limits() throws {
        let index = ScanSearch.Index(of: tree())
        #expect(index.folded == 7)
        let many = folder("/t", (0..<30).map { file("/t", "a\($0)", Int64($0 + 1)) })
        let results = try ScanSearch(text: "a").run(on: ScanSearch.Index(of: many), limit: 10)
        #expect(results.hits.count == 10)
        #expect(results.count == 30)
        #expect(results.hits.first?.name == "a29")
    }

    @Test("A folder and a file inside it move once") @MainActor func overlap() async throws {
        let temp = try TempFolder()
        let inner = try temp.file("sub/a.bin", kilobytes: 8)
        try temp.file("subway.bin", kilobytes: 8)
        var moved: [String] = []
        let model = ScanModel(location: .custom(temp.url), moveItem: { moved.append($0.lastPathComponent) }, readDisk: { _ in nil })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        let version = model.treeVersion
        let sub = temp.url.appendingPathComponent("sub")
        let other = temp.url.appendingPathComponent("subway.bin")
        #expect(model.moveToTrash([(inner, 8_192), (sub, 8_192), (other, 8_192)]).isEmpty)
        #expect(moved.sorted() == ["sub", "subway.bin"])
        #expect(model.root?.size == 0)
        #expect(model.treeVersion != version)
    }

    @Test("A result leads to its folder") @MainActor func place() async throws {
        let temp = try TempFolder()
        try temp.file("a/b/deep.bin")
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        let node = try #require(model.root?.node(at: temp.url.appendingPathComponent("a/b/deep.bin").path))
        model.mode = .search
        model.showInFolders(node)
        #expect(model.mode == .folders)
        #expect(model.current?.name == "b")
    }
}

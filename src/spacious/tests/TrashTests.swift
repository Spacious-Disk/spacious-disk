import Foundation
import Testing
@testable import Spacious

/// Each test uses a folder inside its own temporary folder as the Trash.
@MainActor
@Suite("Trash")
struct TrashTests {
    private func model(_ temp: TempFolder, at path: String = "") -> ScanModel {
        let trash = temp.url.appendingPathComponent(".Trash")
        let url = path.isEmpty ? temp.url : temp.url.appendingPathComponent(path)
        return ScanModel(location: .custom(url), trash: trash, moveItem: {
            try FileManager.default.moveItem(at: $0, to: trash.appendingPathComponent($0.lastPathComponent))
        })
    }

    private func scan(_ model: ScanModel) async throws {
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
    }

    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file(".Trash/old.bin", kilobytes: 64)
        try temp.file("docs/big.bin", kilobytes: 128)
        try temp.file("docs/small.bin", kilobytes: 8)
        return temp
    }

    @Test("A scan that covers the Trash gives its size")
    func size() async throws {
        let temp = try sample()
        let model = model(temp)
        #expect(model.trashSize == 0)
        try await scan(model)
        #expect(model.trashSize == 64 * 1024)
        #expect(model.knowsTrash)
        #expect(!model.hasMoved)
    }

    @Test("A move raises the size of the Trash and leaves the total")
    func move() async throws {
        let temp = try sample()
        let model = model(temp)
        try await scan(model)
        let before = try #require(model.root).size
        let file = try #require(model.largestFiles.first { $0.name == "big.bin" })

        #expect(model.moveToTrash([(url: file.url, size: file.size)]).isEmpty)

        #expect(model.trashSize == 192 * 1024)
        #expect(model.hasMoved)
        #expect(model.root?.size == before)
        #expect(model.root?.itemCount == 3)
    }

    @Test("After the user empties the Trash, the size and the total go down")
    func emptied() async throws {
        let temp = try sample()
        let model = model(temp)
        try await scan(model)
        let before = try #require(model.root).size
        let trash = try #require(model.root?.children.first { $0.name == ".Trash" })
        model.open(trash)
        try FileManager.default.removeItem(at: temp.url.appendingPathComponent(".Trash/old.bin"))

        await model.refreshTrash()

        #expect(model.trashSize == 0)
        #expect(model.root?.size == before - 64 * 1024)
        #expect(model.root?.itemCount == 2)
        #expect(!model.largestFiles.contains { $0.name == "old.bin" })
        #expect(model.current == trash)
    }

    @Test("A Trash that the app can't read keeps its last figure")
    func closed() async throws {
        let temp = try sample()
        let model = model(temp)
        try await scan(model)
        try await temp.withLocked([".Trash"]) { await model.refreshTrash() }
        #expect(model.trashSize == 64 * 1024)
    }

    @Test("A scan without the Trash counts only what the user moved")
    func loose() async throws {
        let temp = try sample()
        let model = model(temp, at: "docs")
        try await scan(model)
        #expect(model.trashSize == 0)
        let file = try #require(model.largestFiles.first)
        #expect(model.moveToTrash([(url: file.url, size: file.size)]).isEmpty)
        #expect(model.trashSize == file.size)
        #expect(!model.knowsTrash)
        #expect(model.root?.size == 8_192)

        for name in ["old.bin", "big.bin"] {
            try FileManager.default.removeItem(at: temp.url.appendingPathComponent(".Trash/\(name)"))
        }
        await model.refreshTrash()
        #expect(model.trashSize == 0)
    }

    @Test("Locations that share a scan share the Trash")
    func shared() async throws {
        let temp = try sample()
        let store = SessionStore { location in
            ScanModel(location: location, trash: temp.url.appendingPathComponent(".Trash"), moveItem: { _ in })
        }
        let whole = store.session(for: .custom(temp.url))
        try await scan(whole)
        let docs = store.session(for: .custom(temp.url.appendingPathComponent("docs")))
        let file = try #require(docs.largestFiles.first)
        #expect(docs.moveToTrash([(url: file.url, size: file.size)]).isEmpty)
        #expect(whole.trashSize == 192 * 1024)
        #expect(docs.trashSize == 192 * 1024)
        #expect(docs.root?.size == 8_192)
    }
}

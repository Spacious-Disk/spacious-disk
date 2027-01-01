import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Reuse a scan")
struct ReuseScanTests {
    private let store = SessionStore { ScanModel(location: $0, moveItem: { _ in }) }

    private func scan(_ url: URL) async throws -> ScanModel {
        let model = store.session(for: .custom(url))
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        return model
    }

    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file("home/docs/big.bin", kilobytes: 64)
        try temp.file("home/small.bin", kilobytes: 8)
        try temp.file("other/huge.bin", kilobytes: 128)
        return temp
    }

    @Test("A folder inside a finished scan shows its part of the results at once")
    func resultsAtOnce() async throws {
        let temp = try sample()
        let whole = try await scan(temp.url)
        let home = store.session(for: .custom(temp.url.appendingPathComponent("home")))

        #expect(home.phase == .finished)
        #expect(home.source == whole.location)
        #expect(home.root?.itemCount == 2)
        #expect(home.largestFiles.map { $0.name } == ["big.bin", "small.bin"])
        #expect(home.scannedAt == whole.scannedAt)
    }

    @Test("A location that is open when the scan ends gets its results too")
    func openLocation() async throws {
        let temp = try sample()
        let home = store.session(for: .custom(temp.url.appendingPathComponent("home")))
        #expect(home.phase == .idle)
        _ = try await scan(temp.url)
        #expect(home.phase == .finished)
    }

    @Test("The newest scan wins")
    func newestWins() async throws {
        let temp = try sample()
        let url = temp.url.appendingPathComponent("home")
        let home = try await scan(url)
        #expect(home.source == nil)
        try temp.file("home/new.bin")
        _ = try await scan(temp.url)
        #expect(store.session(for: .custom(url)).root?.itemCount == 3)

        // A rescan reads the folder itself, and an older scan never replaces it.
        try temp.file("home/newer.bin")
        _ = try await scan(url)
        #expect(home.source == nil)
        #expect(store.session(for: .custom(url)).root?.itemCount == 4)
    }

    @Test("A location stops at its own folder")
    func topFolder() async throws {
        let temp = try sample()
        _ = try await scan(temp.url)
        let home = store.session(for: .custom(temp.url.appendingPathComponent("home")))
        #expect(!home.canGoUp)
        home.goUp()
        #expect(home.current == home.root)

        let docs = try #require(home.root?.children.first { $0.name == "docs" })
        home.open(docs)
        #expect(home.lineage(of: docs).map { $0.name } == ["home", "docs"])
        home.goUp()
        #expect(home.current == home.root)
    }

    @Test("A removal in either location updates both", arguments: [true, false])
    func removal(inHome: Bool) async throws {
        let temp = try sample()
        let whole = try await scan(temp.url)
        let home = store.session(for: .custom(temp.url.appendingPathComponent("home")))
        let file = try #require(home.largestFiles.first)
        let sizes = (whole: try #require(whole.root).size, home: try #require(home.root).size)

        #expect((inHome ? home : whole).moveToTrash([(url: file.url, size: file.size)]).isEmpty)

        #expect(whole.root?.size == sizes.whole - file.size)
        #expect(home.root?.size == sizes.home - file.size)
        #expect(whole.largestFiles.map { $0.name } == ["huge.bin", "small.bin"])
        #expect(home.largestFiles.map { $0.name } == ["small.bin"])
        #expect(whole.root?.itemCount == 2)
    }

    @Test("A location whose folder goes to the Trash asks for a scan again")
    func folderGone() async throws {
        let temp = try sample()
        let whole = try await scan(temp.url)
        let docs = store.session(for: .custom(temp.url.appendingPathComponent("home/docs")))
        #expect(docs.phase == .finished)
        let node = try #require(whole.root?.children.first { $0.name == "home" })

        #expect(whole.moveToTrash([(url: node.url, size: node.size)]).isEmpty)

        #expect(docs.phase == .idle)
        #expect(docs.root == nil)
    }

    @Test("A folder that the scan skipped asks for its own scan")
    func skipped() async throws {
        let temp = try sample()
        try await temp.withLocked(["home"]) { _ = try await scan(temp.url) }
        #expect(store.session(for: .custom(temp.url.appendingPathComponent("home"))).phase == .idle)
    }

    @Test("A folder outside the scan asks for its own scan")
    func outside() async throws {
        let temp = try sample()
        _ = try await scan(temp.url.appendingPathComponent("home"))
        #expect(store.session(for: .custom(temp.url)).phase == .idle)
        #expect(store.session(for: .custom(temp.url.appendingPathComponent("other"))).phase == .idle)
    }
}

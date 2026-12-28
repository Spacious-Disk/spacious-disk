import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("REQ-001: ScanModel")
struct ScanModelTests {
    private struct Refused: Error {}

    /// Builds a model that never touches the real Trash.
    private func model(for folder: TempFolder,
                       move: @escaping (URL) throws -> Void = { _ in throw Refused() }) -> ScanModel {
        ScanModel(location: .custom(folder.url), moveItem: move)
    }

    private func finish(_ model: ScanModel) async throws {
        let limit = ContinuousClock.now + .seconds(20)
        while model.isScanning {
            try #require(ContinuousClock.now < limit, "the scan did not end")
            try await Task.sleep(for: .milliseconds(5))
        }
    }

    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file("a/b/big.bin", kilobytes: 64)
        try temp.file("a/mid.bin", kilobytes: 32)
        try temp.file("small.bin", kilobytes: 8)
        return temp
    }

    // MARK: AC-1 Lifecycle

    @Test("AC-1: a scan goes from idle to finished with results")
    func completes() async throws {
        let temp = try sample()
        let model = model(for: temp)
        #expect(model.phase == .idle)

        model.start()
        #expect(model.phase == .scanning)
        try await finish(model)

        #expect(model.phase == .finished)
        #expect(model.root?.itemCount == 3)
        #expect(model.current == model.root)
        #expect(model.largestFiles.map(\.name) == ["big.bin", "mid.bin", "small.bin"])
    }

    @Test("AC-1: a stop before any result returns to idle and stays there")
    func stopsFirstScan() async throws {
        let temp = try sample()
        let model = model(for: temp)

        model.start()
        model.cancel()
        try await Task.sleep(for: .milliseconds(300))

        #expect(model.phase == .idle)
        #expect(model.root == nil)
    }

    @Test("AC-1: a stop during a second scan keeps the first results")
    func stopsSecondScan() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        let first = model.root

        model.start()
        model.cancel()
        try await Task.sleep(for: .milliseconds(300))

        #expect(model.phase == .finished)
        #expect(model.root == first)
    }

    @Test("AC-1: a second scan sees new files")
    func rescans() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        try temp.file("new.bin")

        model.start()
        try await finish(model)

        #expect(model.root?.itemCount == 4)
    }

    @Test("AC-1: the shares in a folder add up to 1")
    func sharesAddUp() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        let root = try #require(model.root)

        let sum = root.children.reduce(0) { $0 + $1.fraction(of: root.size) }

        #expect(abs(sum - 1) < 0.0001)
    }

    // MARK: AC-2 Navigation

    @Test("AC-2: opening a folder goes forward and leaving it goes back")
    func navigates() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        let root = try #require(model.root)
        let a = try #require(root.children.first { $0.name == "a" })
        let b = try #require(a.children.first { $0.name == "b" })

        model.open(a)
        #expect(model.current == a)
        #expect(model.forward)
        model.open(b)
        #expect(model.current == b)
        #expect(model.forward)

        model.goUp()
        #expect(model.current == a)
        #expect(!model.forward)

        model.open(b)
        model.open(root)
        #expect(model.current == root)
        #expect(!model.forward)
    }

    @Test("AC-2: a file doesn't open, and the root has no way up")
    func navigationLimits() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        let root = try #require(model.root)
        let file = try #require(root.children.first { $0.name == "small.bin" })

        model.open(file)
        #expect(model.current == root)
        model.goUp()
        #expect(model.current == root)
    }

    // MARK: AC-3 Removal

    @Test("AC-3: a moved folder leaves the tree and the largest files")
    func movesFolder() async throws {
        let temp = try sample()
        var moved: [String] = []
        let model = model(for: temp) { moved.append($0.lastPathComponent) }
        model.start()
        try await finish(model)
        let root = try #require(model.root)
        let a = try #require(root.children.first { $0.name == "a" })

        let failures = model.moveToTrash([(url: a.url, size: a.size)])

        #expect(failures.isEmpty)
        #expect(moved == ["a"])
        #expect(root.children.map(\.name) == ["small.bin"])
        #expect(root.itemCount == 1)
        #expect(root.size == root.children.first?.size)
        #expect(model.largestFiles.map(\.name) == ["small.bin"])
    }

    @Test("AC-3: a refused move changes nothing and names the item")
    func refusesMove() async throws {
        let temp = try sample()
        let model = model(for: temp)
        model.start()
        try await finish(model)
        let root = try #require(model.root)
        let size = root.size
        let file = try #require(model.largestFiles.last)

        let failures = model.moveToTrash([(url: file.url, size: file.size)])

        #expect(failures.count == 1)
        #expect(failures.first?.hasPrefix("small.bin: ") == true)
        #expect(root.size == size)
        #expect(model.largestFiles.count == 3)
    }

    // MARK: Skipped folders

    @Test("Skipped: the count belongs to the results on screen")
    func skippedCount() async throws {
        let temp = try sample()
        try temp.file("locked/secret.bin")
        let model = model(for: temp)
        try await temp.withLocked(["locked"]) {
            model.start()
            try await finish(model)
        }
        #expect(model.skippedFolders == 1)

        // A stopped scan keeps the old results, so it keeps their count.
        model.start()
        model.cancel()
        #expect(model.skippedFolders == 1)

        model.start()
        try await finish(model)
        #expect(model.skippedFolders == 0)
    }

    @Test("Skipped: the notice text", arguments: [
        (0, nil), (1, "1 folder couldn't be read"), (3, "3 folders couldn't be read"),
    ] as [(Int, String?)])
    func skippedText(count: Int, text: String?) {
        #expect(SkippedFoldersNotice.title(for: count) == text)
    }
}

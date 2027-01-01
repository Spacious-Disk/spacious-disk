import Foundation
import Testing
@testable import Spacious

/// Each test keeps its saved scans in a temporary folder of its own.
@MainActor
@Suite("Saved scans")
struct SavedScanTests {
    private let home: TempFolder
    private let store: ScanStore

    init() throws {
        home = try TempFolder()
        store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
    }

    private func model(_ temp: TempFolder, disk: VolumeInfo? = nil) -> ScanModel {
        ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in disk }, store: store)
    }

    private func scan(_ model: ScanModel) async throws {
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        await model.saving?.value
    }

    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file("films/big.mov", kilobytes: 3_000)
        try temp.file("films/clip.mov", kilobytes: 2_000)
        try temp.file("films/note.txt", kilobytes: 8)
        try temp.file("Tool.app/Contents/tool", kilobytes: 1_500)
        for i in 0..<5 { try temp.file("small/\(i).txt", kilobytes: 4) }
        return temp
    }

    @Test("A new window shows the last scan and its date")
    func restart() async throws {
        let temp = try sample()
        let first = model(temp)
        try await scan(first)
        let second = model(temp)
        await second.restore()

        let old = try #require(first.root), new = try #require(second.root)
        #expect(second.phase == .finished)
        #expect(second.isRestored && !first.isRestored)
        #expect(second.scannedAt == first.scannedAt)
        #expect(new.size == old.size)
        #expect(new.itemCount == old.itemCount)
        #expect(second.largestFiles.map { $0.name } == ["big.mov", "clip.mov", "Tool.app"])
        let films = try #require(new.children.first)
        #expect(films.name == "films" && films.children.map { $0.name } == ["big.mov", "clip.mov", "Smaller items"])
        #expect(films.children[0].url.path == temp.url.path + "/films/big.mov")
        #expect(new.children[1].isPackage)
        #expect(films.parent == new)
        #expect(new.children.last?.isAggregate == true, "The folder with small files joins the rest")
    }

    @Test("A restored disk scan still accounts for the whole disk")
    func disk() async throws {
        let temp = try sample()
        let disk = VolumeInfo(name: "Test", total: 90_000_000, available: 30_000_000, systemVolumes: 5_000_000)
        try await scan(model(temp, disk: disk))
        let second = model(temp)
        await second.restore()
        let root = try #require(second.root)
        #expect(root.size == 60_000_000)
        #expect(root.children.contains { $0.isSystemVolumes && $0.size == 5_000_000 })
        #expect(root.children.contains { $0.isUnknown })
        #expect(second.disk?.available == 30_000_000)
    }

    @Test("After a move to the Trash, the saved scan loses the item")
    func move() async throws {
        let temp = try sample()
        let first = model(temp)
        try await scan(first)
        let file = try #require(first.largestFiles.first)
        #expect(first.moveToTrash([(url: file.url, size: file.size)]).isEmpty)
        await first.saving?.value
        let second = model(temp)
        await second.restore()
        #expect(second.root?.size == first.root?.size)
        #expect(second.largestFiles.map { $0.name } == ["clip.mov", "Tool.app"])
    }

    @Test("A damaged file, another format, and another folder give no results")
    func damaged() async throws {
        let temp = try sample()
        let first = model(temp)
        try await scan(first)
        let file = store.file(for: temp.url.path)
        let good = try Data(contentsOf: file)

        try Data("no scan".utf8).write(to: file)
        #expect(store.load(temp.url.path) == nil)
        var other = try PropertyListDecoder().decode(SavedScan.self, from: good)
        other.version = 99
        try PropertyListEncoder().encode(other).write(to: file)
        #expect(store.load(temp.url.path) == nil)
        try good.write(to: store.file(for: "/elsewhere"))
        #expect(store.load("/elsewhere") == nil)

        let second = model(temp)
        await second.restore()
        #expect(second.phase == .idle)
    }

    @Test("A list with a wrong parent gives no tree")
    func wrongParent() {
        func item(_ parent: Int, _ kind: SavedScan.Kind) -> SavedScan.Item {
            SavedScan.Item(parent: parent, name: "x", kind: kind, size: 1, itemCount: 1, modified: nil, lastChange: nil)
        }
        #expect(SavedScan.tree(of: [], at: "/x") == nil)
        #expect(SavedScan.tree(of: [item(0, .folder)], at: "/x") == nil)
        #expect(SavedScan.tree(of: [item(-1, .folder), item(1, .file)], at: "/x") == nil)
        #expect(SavedScan.tree(of: [item(-1, .folder), item(0, .file), item(1, .file)], at: "/x") == nil)
        #expect(SavedScan.tree(of: [item(-1, .folder), item(0, .file)], at: "/x") != nil)
    }

    @Test("Only the user account can read the files")
    func permissions() async throws {
        let temp = try sample()
        try await scan(model(temp))
        func mode(_ url: URL) throws -> Int? {
            try FileManager.default.attributesOfItem(atPath: url.path)[.posixPermissions] as? Int
        }
        #expect(try mode(store.folder) == 0o700)
        #expect(try mode(store.file(for: temp.url.path)) == 0o600)
    }

    @Test("A newer scan stays when older results arrive")
    func newerStays() async throws {
        let temp = try sample()
        try await scan(model(temp))
        let second = model(temp)
        second.start()
        await second.restore()
        while second.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        await second.restore()
        #expect(!second.isRestored)
        #expect(second.root?.children.count == 3)
    }

    @Test("The app keeps no scan of an external disk, and none while the setting is off")
    func notKept() {
        #expect(ScanStore.keeps("/Users/someone", isOn: true))
        #expect(!ScanStore.keeps("/Volumes/Work", isOn: true))
        #expect(!ScanStore.keeps("/Users/someone", isOn: false))
    }

    @Test("To discard the saved scans, the app moves their folder to the Trash")
    func discard() async throws {
        let temp = try sample()
        try await scan(model(temp))
        var moved: [URL] = []
        try store.discard { moved.append($0) }
        #expect(moved == [store.folder])
        let empty = ScanStore(folder: home.url.appendingPathComponent("none"))
        try empty.discard { moved.append($0) }
        #expect(moved.count == 1, "There is nothing to move")
    }

    @Test("A new scan shows what changed by 10 MB or more", arguments: [false, true])
    func changes(afterRestart: Bool) async throws {
        let temp = try sample()
        try temp.file("old/gone.bin", kilobytes: 12_000)
        try temp.file("old/stays.bin", kilobytes: 1_200)
        var model = model(temp)
        try await scan(model)
        #expect(model.changes(in: try #require(model.root)).isEmpty, "There is no scan to compare with")
        if afterRestart {
            model = self.model(temp)
            await model.restore()
        }
        try temp.file("films/new.mov", kilobytes: 12_000)
        try FileManager.default.removeItem(at: temp.url.appendingPathComponent("old/gone.bin"))
        try await scan(model)

        let root = try #require(model.root)
        func change(_ name: String, in folder: FileNode) throws -> Int64? {
            model.changes(in: folder)[try #require(folder.children.first { $0.name == name }).id]
        }
        #expect(try change("films", in: root) == 12_288_000)
        #expect(try change("old", in: root) == -12_288_000)
        #expect(try change("Tool.app", in: root) == nil)
        let films = try #require(root.children.first { $0.name == "films" })
        #expect(try change("new.mov", in: films) == 12_288_000)
        #expect(try change("big.mov", in: films) == nil)
    }
}

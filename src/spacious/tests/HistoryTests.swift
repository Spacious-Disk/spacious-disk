import Foundation
import Testing
@testable import Spacious

@MainActor @Suite("History") struct HistoryTests {
    private let home: TempFolder
    private let store: ScanStore

    init() throws {
        home = try TempFolder()
        store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
    }

    private func saved(day: Double, size: Int64 = 5_000_000) -> SavedScan {
        SavedScan(path: "/t", scannedAt: Date(timeIntervalSince1970: day * 86_400), duration: 1, disk: nil, skippedCount: 0, skipped: [],
                  items: [.init(parent: -1, name: "t", kind: .folder, size: size, itemCount: 1, modified: nil, lastChange: nil)])
    }
    private func file(_ folder: String, _ name: String, _ megabytes: Int64) -> FileNode {
        FileNode(in: URL(fileURLWithPath: folder, isDirectory: true), name: name, modified: nil, size: megabytes * 1_000_000, itemCount: 1)
    }
    private func folder(_ path: String, _ children: [FileNode]) -> FileNode {
        FileNode(url: URL(fileURLWithPath: path, isDirectory: true), isDirectory: true, modified: nil,
                 size: children.reduce(0) { $0 + $1.size }, itemCount: children.count, children: children)
    }

    @Test("A full history keeps the first scan, the newest, and a spread between them") func limit() throws {
        // One scan a month, and then many on one day.
        let days = (0..<8).map { Double($0) * 30 } + (1...12).map { 210 + Double($0) / 100 }
        for day in days { try store.record(saved(day: day, size: Int64(day * 100))) }
        let entries = store.history(of: "/t")
        #expect(entries.count == ScanStore.historyLimit)
        #expect(entries.map(\.date) == entries.map(\.date).sorted())
        let kept = entries.map { $0.date.timeIntervalSince1970 / 86_400 }
        #expect(Array(kept.prefix(8)) == Array(days.prefix(8)), "The crowded day gives way")
        #expect(kept.last == days.last)
        for entry in entries { #expect(store.load(entry, of: "/t")?.scannedAt == entry.date) }
        #expect(Set(entries.map(\.slot)).count == entries.count)
        #expect(entries.last?.size == Int64(days[days.count - 1] * 100))
        #expect(store.history(of: "/other").isEmpty)
    }

    @Test("A damaged index or a replaced file does no harm") func damage() throws {
        try store.record(saved(day: 1))
        let entry = try #require(store.history(of: "/t").first)
        let other = ScanStore.Entry(slot: entry.slot, date: .now, size: 1, itemCount: 1)
        #expect(store.load(other, of: "/t") == nil)
        let index = store.historyFolder(for: "/t").appendingPathComponent("index.plist")
        #expect(try FileManager.default.attributesOfItem(atPath: index.path)[.posixPermissions] as? Int == 0o600)
        try Data("no".utf8).write(to: index)
        #expect(store.history(of: "/t").isEmpty)
        try store.record(saved(day: 2))
        #expect(store.history(of: "/t").count == 1)
    }

    @Test("Each change appears once, at its own place") func compare() {
        let old = folder("/t", [
            folder("/t/films", [file("/t/films", "a.mov", 100), file("/t/films", "b.mov", 50), file("/t/films", "gone.mov", 30)]),
            folder("/t/old", [file("/t/old", "x", 40)]),
            folder("/t/many", (0..<20).map { file("/t/many", "\($0)", 2) }),
            file("/t", "same", 70),
        ])
        let new = folder("/t", [
            folder("/t/films", [file("/t/films", "a.mov", 160), file("/t/films", "b.mov", 30)]),
            folder("/t/fresh", [file("/t/fresh", "y", 90)]),
            folder("/t/many", (0..<20).map { file("/t/many", "\($0)", 3) }),
            file("/t", "same", 75),
        ])
        let changes = ScanChange.find(from: old, to: new, minimum: 10_000_000)
        #expect(changes.map(\.path) == ["/t/fresh", "/t/films/a.mov", "/t/old", "/t/films/gone.mov", "/t/films/b.mov", "/t/many"])
        #expect(changes.map(\.kind) == [.added, .grown, .removed, .removed, .shrunk, .smaller])
        #expect(changes.map { $0.change / 1_000_000 } == [90, 60, -40, -30, -20, 20])
    }

    @Test("An item that the old scan may have folded away is not new") func folded() {
        let small = FileNode(url: URL(fileURLWithPath: "/t/.spacious-aggregate"), name: "Smaller items", isDirectory: false,
                             isAggregate: true, modified: nil, size: 20_000_000, itemCount: 30)
        let changes = ScanChange.find(from: folder("/t", [small]), to: folder("/t", [file("/t", "a", 40)]), minimum: 10_000_000)
        #expect(changes.map(\.kind) == [.smaller])
        #expect(changes.first?.change == 20_000_000)
    }

    @Test("After a restart, the model still knows the scan before the last") func restart() async throws {
        let temp = try TempFolder()
        try temp.file("a/one.bin", kilobytes: 2_000)
        func model() -> ScanModel {
            ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil }, store: store)
        }
        func scan(_ model: ScanModel) async throws {
            model.start()
            while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
            await model.saving?.value
        }
        let first = model()
        try await scan(first)
        #expect(first.earlierScans.isEmpty)
        try temp.file("a/two.bin", kilobytes: 12_000)
        try await scan(first)
        #expect(first.earlierScans.count == 1)
        try temp.file("b/three.bin", kilobytes: 20_000)
        try await scan(first)

        let second = model()
        await second.restore()
        #expect(second.earlierScans.count == 2)
        #expect(second.previous?.date == second.earlierScans.last?.date)
        #expect(await second.findChanges().map(\.name) == ["b"])
        await second.compare(with: try #require(second.earlierScans.first))
        #expect(second.previous?.date == second.earlierScans.first?.date)
        #expect(await second.findChanges().map(\.name) == ["b", "two.bin"])
    }
}

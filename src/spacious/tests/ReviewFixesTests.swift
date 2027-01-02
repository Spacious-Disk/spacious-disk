import AppKit
import Foundation
import PDFKit
import SwiftUI
import Testing
@testable import Spacious

/// One test for each fault that the reviews of version 0.36.0 found.
@MainActor @Suite("Review fixes") struct ReviewFixesTests {
    private func model(_ url: URL, store: ScanStore? = nil, move: @escaping (URL) throws -> Void = { _ in }) -> ScanModel {
        ScanModel(location: .custom(url), trash: URL(fileURLWithPath: "/nowhere/.Trash"), moveItem: move, readDisk: { _ in nil }, store: store)
    }
    private func scan(_ model: ScanModel) async throws {
        model.start()
        try await finish(model)
    }
    private func finish(_ model: ScanModel) async throws {
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        await model.saving?.value
    }

    // MARK: Trash

    @Test("A closed folder takes its items out of the selection") func collapsedRow() async throws {
        let temp = try TempFolder()
        for i in 0..<3 { for j in 0..<3 { try temp.file("f\(i)/x\(j).bin", kilobytes: 4 + i * 8 + j * 4) } }
        let model = model(temp.url)
        try await scan(model)
        let picks = DetailsSelection()
        let view = NSHostingView(rootView: DetailsView(model: model, folder: try #require(model.root), requestTrash: { _ in }, picks: picks))
        let window = NSWindow(contentRect: CGRect(x: 0, y: 0, width: 800, height: 500), styleMask: [.titled], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        window.contentView = view
        defer { window.close() }
        func settle() async throws {
            for _ in 0..<10 { view.layoutSubtreeIfNeeded(); try await Task.sleep(for: .milliseconds(20)) }
        }
        func outlines(in view: NSView) -> [NSOutlineView] {
            view.subviews.flatMap { ($0 as? NSOutlineView).map { [$0] } ?? outlines(in: $0) }
        }
        try await settle()
        let table = try #require(outlines(in: view).first)
        table.expandItem(table.item(atRow: 0))
        try await settle()
        table.selectRowIndexes([1], byExtendingSelection: false)
        try await settle()
        #expect(picks.nodes.map(\.name) == ["x2.bin"])
        table.collapseItem(table.item(atRow: 0))
        try await settle()
        #expect(picks.nodes.isEmpty && picks.ids.isEmpty, "A command must not reach a hidden item")
        table.selectRowIndexes([1], byExtendingSelection: false)
        try await settle()
        #expect(picks.nodes.map(\.name) == ["f1"])
    }

    @Test("A move that works in part still reaches the saved scan") func partialMove() async throws {
        let temp = try TempFolder(), home = try TempFolder()
        let store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
        for name in ["a", "b", "c", "d"] { try temp.file(name + ".bin", kilobytes: 2_000) }
        let model = model(temp.url, store: store)
        try await scan(model)
        let root = try #require(model.root)
        let found = try await Duplicates.find(in: root, scope: .init(everywhere: true), progress: .init())
        model.duplicates.show(found)
        model.duplicates.selectExtras(keep: .oldest)
        let picked = model.duplicates.selection.sorted()
        try #require(picked.count == 3)
        for path in picked.dropFirst() { try Data("changed".utf8).write(to: URL(fileURLWithPath: path)) }
        #expect(model.moveToTrash(picked.map { (URL(fileURLWithPath: $0), 2_048_000) }).count == 2)
        await model.saving?.value
        let names = try #require(store.load(temp.url.path)).items.map(\.name)
        #expect(!names.contains((picked[0] as NSString).lastPathComponent))
    }

    @Test("The Folders view leaves a folder that another view removed") func removedFolder() async throws {
        let temp = try TempFolder()
        try temp.file("a/b/x.bin"); try temp.file("c.bin")
        let model = model(temp.url)
        try await scan(model)
        let b = try #require(model.root?.node(at: temp.url.path + "/a/b"))
        model.open(b)
        #expect(model.current === b)
        _ = model.moveToTrash([(temp.url.appendingPathComponent("a"), 4_096)])
        #expect(model.current === model.root)
    }

    // MARK: Results

    @Test("The last pick wins, also if the first one loads later") func lastPick() async throws {
        let temp = try TempFolder(), home = try TempFolder()
        try temp.file("one.bin", kilobytes: 2_000)
        let model = model(temp.url, store: ScanStore(folder: home.url.appendingPathComponent("Scans")))
        for _ in 0..<4 { try await scan(model) }
        let entries = model.earlierScans
        try #require(entries.count == 3)
        await model.compare(with: entries[1])
        let first = Task { await model.compare(with: entries[0]) }
        await Task.yield()
        let second = Task { await model.compare(with: entries[1]) }
        _ = await (first.value, second.value)
        #expect(model.previous?.date == entries[1].date)
    }

    @Test("A scan that starts before the saved one has loaded still compares") func earlyScan() async throws {
        let temp = try TempFolder(), home = try TempFolder()
        let store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
        try temp.file("one.bin", kilobytes: 2_000)
        try await scan(model(temp.url, store: store))
        let second = model(temp.url, store: store)
        try await scan(second)
        for _ in 0..<100 where second.previous == nil { try await Task.sleep(for: .milliseconds(10)) }
        #expect(second.earlierScans.count == 1)
        #expect(second.previous?.date == second.earlierScans.first?.date)
    }

    @Test("Results from a wider scan drop the old duplicates") func adopted() async throws {
        let temp = try TempFolder()
        try temp.file("in/a.bin", kilobytes: 100)
        let inner = model(temp.url.appendingPathComponent("in")), outer = model(temp.url)
        try await scan(inner)
        let copies = ["a", "b"].map { Duplicates.Copy(url: temp.url.appendingPathComponent("in/\($0).bin"), modified: .now, ownBytes: 1) }
        inner.duplicates.show([.init(id: "x", size: 1, copies: copies)])
        try await scan(outer)
        #expect(inner.adopt(from: outer))
        #expect(inner.duplicates.groups.isEmpty && inner.duplicates.phase == .idle)
    }

    @Test("Rules cover /private, accents, and names that start with a tilde") func rules() {
        #expect(Exclusions("/private/tmp").skips("tmp", in: "/private"))
        #expect(Exclusions("/a/b//").skips("b", in: "/a"))
        #expect(Exclusions("caf?").skips("café", in: "/"))
        #expect(Exclusions("caf?").skips("cafe\u{301}", in: "/"))
        #expect(Exclusions("café*").skips("cafe\u{301}.txt", in: "/"))
        #expect(Exclusions("~$*").skips("~$Report.docx", in: "/"))
        #expect(!Exclusions("*.tmp").skips("a.tmp.txt", in: "/"))
        #expect(Exclusions("*a*b*").skips("xxaxxbxx", in: "/") && !Exclusions("*a*b").skips("ba", in: "/"))
    }

    @Test("A small disk near its limit gives one notification") func smallDisk() {
        var available: Int64 = 3_100_000_000, sent = 0
        let alert = SpaceAlert(readDisk: { _ in VolumeInfo(name: "Stick", total: 32_000_000_000, available: available) }, notify: { _ in sent += 1 })
        for next in [3_100_000_000, 3_210_000_000, 3_100_000_000, 3_210_000_000, 3_100_000_000] as [Int64] {
            available = next
            alert.check([.startupDisk], limit: 10_000_000_000, notifies: true)
        }
        #expect(sent == 1)
        available = 4_000_000_000; alert.check([.startupDisk], limit: 10_000_000_000, notifies: true)
        available = 3_000_000_000; alert.check([.startupDisk], limit: 10_000_000_000, notifies: true)
        #expect(sent == 2)
    }

    @Test("The command follows a link, and fails for a folder that it can't read") func command() async throws {
        let temp = try TempFolder()
        try temp.file("real/a.bin", kilobytes: 40)
        try temp.folder("closed")
        let link = temp.url.appendingPathComponent("link")
        try FileManager.default.createSymbolicLink(at: link, withDestinationURL: temp.url.appendingPathComponent("real"))
        var out = Data(), err = ""
        let tool = CommandLineTool(store: nil, write: { out.append($0) }, complain: { err += $0 })
        #expect(await tool.run(["scan", link.path]) == 0)
        #expect(String(decoding: out, as: UTF8.self).contains("a.bin"))
        try await temp.withLocked(["closed"]) {
            #expect(await tool.run(["scan", temp.url.path + "/closed"]) == 1)
        }
        #expect(err.contains("closed"))
    }

    @Test("A PDF names each large folder and says what it leaves out") func pdf() throws {
        func folder(_ path: String, _ children: [FileNode], size: Int64) -> FileNode {
            FileNode(url: URL(fileURLWithPath: path, isDirectory: true), isDirectory: true, modified: nil, size: size, itemCount: 1, children: children)
        }
        let tops = (0..<30).map { top in
            folder("/t/top\(top)x", (0..<50).map { folder("/t/top\(top)x/sub\($0)", [], size: 1_000) }, size: 1_000_000 - Int64(top))
        }
        let report = Report(of: folder("/t", tops, size: 30_000_000), scannedAt: .now, disk: nil, statistics: nil)
        let text = try #require(PDFDocument(data: report.pdf())?.string)
        for top in 0..<30 { #expect(text.contains("top\(top)x")) }
        #expect(text.contains("The 200 largest of 1,530"))
    }

    @Test("A search for duplicates follows the rules in folders that the scan folded") func foldedRules() async throws {
        let temp = try TempFolder()
        for name in ["a", "b"] { try temp.file("\(name)/one.bin", kilobytes: 200) }
        try temp.file("secret/copy.bin", kilobytes: 200)
        var options = ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 0, largestFilesLimit: 10)
        options.exclusions = Exclusions("secret")
        let root = await DiskScanner(options: options, progress: ScanProgress()).scan(root: temp.url).node
        try #require(root.children.map(\.isAggregate) == [true])
        let search = DuplicateSearch()
        search.scope.minimumSize = 100_000
        search.scope.everywhere = true
        search.start(in: root, exclusions: options.exclusions)
        while search.phase == .running { try await Task.sleep(for: .milliseconds(10)) }
        #expect(search.groups.map(\.copies.count) == [2])
    }

    @Test("A sparse duplicate counts with its size on disk") func sparse() async throws {
        let temp = try TempFolder()
        for name in ["a", "b"] {
            let file = try temp.file(name + ".bin", kilobytes: 64)
            let handle = try FileHandle(forWritingTo: file)
            try handle.truncate(atOffset: 50_000_000)
            try handle.close()
        }
        let model = model(temp.url)
        try await scan(model)
        let before = try #require(model.root?.size)
        model.duplicates.show(try await Duplicates.find(in: model.root!, scope: .init(minimumSize: 1, everywhere: true), progress: .init()))
        model.duplicates.selectExtras(keep: .oldest)
        let items = model.duplicates.selectedItems
        #expect(items.count == 1 && items[0].size == before / 2)
    }

    @Test("An extension filter takes that extension only") func extensions() {
        let files = ["/t/a.js", "/t/b.json", "/t/v.js/z.mov", "/t/C.JS"].map {
            LargeFile(url: URL(fileURLWithPath: $0), size: 1, modified: nil, isPackage: false)
        }
        #expect(FileFilter(fileExtension: "js").apply(to: files).map(\.name) == ["a.js", "C.JS"])
        #expect(FileFilter(fileExtension: "js").isOn)
    }

    @Test("Find asks for the search field each time") func find() throws {
        let model = model(try TempFolder().url)
        model.find(); model.find()
        #expect(model.mode == .search && model.searchRequests == 2)
    }
}

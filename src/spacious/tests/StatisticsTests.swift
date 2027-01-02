import Foundation
import Testing
@testable import Spacious

@Suite("Statistics") struct StatisticsTests {
    private let options = ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 3, largestFilesLimit: 50)

    private func scan(_ temp: TempFolder) async -> (root: FileNode, statistics: ScanStatistics) {
        let progress = ScanProgress()
        let result = await DiskScanner(options: options, progress: progress).scan(root: temp.url)
        return (result.node, progress.statistics)
    }

    @Test("The tally holds every file, also the folded ones") func allFiles() async throws {
        let temp = try TempFolder()
        for index in 0..<20 { try temp.file("many/photo\(index).JPG", kilobytes: 8) }
        try temp.file("film.mov", kilobytes: 40)
        try temp.file("a/b/c/deep.jpg", kilobytes: 8)
        try temp.file("README")
        let (root, statistics) = await scan(temp)
        let photos = try #require(statistics.extensions.first { $0.name == "jpg" })
        #expect(photos.count == 21)
        #expect(photos.bytes == 21 * 8_192)
        #expect(statistics.extensions.first { $0.name == "" }?.count == 1)
        #expect(statistics.total.count == 23)
        #expect(statistics.total.bytes == root.size)
        let kinds = statistics.kinds
        #expect(kinds.first?.kind == .image)
        #expect(kinds.first { $0.kind == .video }?.tally.count == 1)
        #expect(!statistics.isPartial)
    }

    @Test("A bundle counts once") func bundle() async throws {
        let temp = try TempFolder()
        try temp.file("Tool.app/Contents/MacOS/tool", kilobytes: 12)
        try temp.file("Tool.app/Contents/Resources/a.png", kilobytes: 4)
        let (root, statistics) = await scan(temp)
        #expect(statistics.extensions.map(\.name) == ["app"])
        #expect(statistics.total.count == 1)
        #expect(statistics.total.bytes == root.size)
        #expect(statistics.kinds.map(\.kind) == [.app])
    }

    @Test("Each file counts in the group of its age") func ages() async throws {
        let temp = try TempFolder()
        for (name, days) in [("new", 1.0), ("spring", 100), ("old", 400), ("ancient", 4_000)] {
            let url = try temp.file(name)
            try FileManager.default.setAttributes([.modificationDate: Date.now.addingTimeInterval(-days * 86_400)],
                                                  ofItemAtPath: url.path)
        }
        let (_, statistics) = await scan(temp)
        #expect(statistics.ages.filter { $0.tally.count > 0 }.map(\.group) == [.month, .halfYear, .twoYears, .older])
        #expect(statistics.ages.allSatisfy { $0.tally.count <= 1 })
        #expect(statistics.ages.count == AgeGroup.allCases.count)
    }

    @Test("Rare extensions add up in one entry") func rare() {
        var counter = ScanStatistics.Counter()
        for index in 0..<(ScanStatistics.extensionLimit + 5) {
            counter.add(name: "f.x\(index)", bytes: Int64(1_000 - index), modified: nil)
        }
        let statistics = counter.statistics
        #expect(statistics.extensions.count == ScanStatistics.extensionLimit)
        #expect(statistics.rest.count == 5)
        #expect(statistics.total.count == ScanStatistics.extensionLimit + 5)
        #expect(statistics.kinds.reduce(0) { $0 + $1.tally.count } == statistics.total.count)
    }

    @Test("A .bin file is no archive") func binary() {
        #expect(FileFilter.Kind(fileExtension: "bin") == .other)
        #expect(FileFilter.Kind(fileExtension: "zip") == .archive)
    }

    @Test("The extension of a name", arguments: [
        ("a.JPG", "jpg"), (".zshrc", ""), ("noext", ""), ("archive.tar.gz", "gz"), ("trailing.", ""),
        ("Report 2. final version", ""), ("a.averyveryverylongextension", ""),
    ]) func extensions(name: String, expected: String) {
        #expect(ScanStatistics.fileExtension(of: name) == expected)
    }

    @Test("A location inside a wider scan counts the files of the tree") func shared() async throws {
        let temp = try TempFolder()
        for index in 0..<10 { try temp.file("sub/photo\(index).jpg", kilobytes: 8) }
        let (root, _) = await scan(temp)
        let sub = try #require(root.node(at: temp.url.appendingPathComponent("sub").path))
        let statistics = ScanStatistics(of: sub)
        #expect(statistics.isPartial)
        #expect(statistics.extensions.first?.count == 3)
    }

    @Test("A saved scan keeps the tally, and an older file without one still loads") func saved() async throws {
        let temp = try TempFolder()
        try temp.file("a.mov", kilobytes: 2_000)
        let (root, statistics) = await scan(temp)
        let keep = try TempFolder()
        let store = ScanStore(folder: keep.url.appendingPathComponent("Scans"))
        var saved = SavedScan(path: temp.url.path, scannedAt: .now, duration: 1, disk: nil, skippedCount: 0,
                              skipped: [], items: SavedScan.items(of: root), statistics: statistics)
        try store.save(saved)
        #expect(store.load(temp.url.path)?.statistics == statistics)
        saved.statistics = nil
        try store.save(saved)
        let older = try #require(store.load(temp.url.path))
        #expect(older.statistics == nil)
    }

    @Test("The results show the tally, and a kind leads to its files") @MainActor func model() async throws {
        let temp = try TempFolder()
        try temp.file("sub/a.mov", kilobytes: 2_000)
        try temp.file("b.zip", kilobytes: 2_000)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        #expect(model.statistics?.total.count == 2)
        #expect(model.statistics?.isPartial == false)

        model.showFiles(FileFilter(kind: .video))
        #expect(model.mode == .files)
        #expect(model.fileFilter.apply(to: model.largestFiles).map(\.name) == ["a.mov"])

        let inner = ScanModel(location: .custom(temp.url.appendingPathComponent("sub")), moveItem: { _ in })
        #expect(inner.adopt(from: model))
        #expect(inner.statistics?.isPartial == true)
    }
}

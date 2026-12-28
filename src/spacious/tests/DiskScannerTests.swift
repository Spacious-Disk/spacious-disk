import Foundation
import Testing
@testable import Spacious

@Suite("REQ-001: DiskScanner")
struct DiskScannerTests {
    private func scan(_ folder: TempFolder, includeHidden: Bool = true, packagesAsFiles: Bool = true,
                      childLimit: Int = 250, largestFilesLimit: Int = 200,
                      progress: ScanProgress = ScanProgress()) async -> DiskScanner.Partial {
        let options = ScanOptions(includeHidden: includeHidden, packagesAsFiles: packagesAsFiles,
                                  childLimit: childLimit, largestFilesLimit: largestFilesLimit)
        return await DiskScanner(options: options, progress: progress).scan(root: folder.url)
    }

    // MARK: AC-1 Ranking

    @Test("AC-1: ranks children biggest first and totals them")
    func ranksChildren() async throws {
        let temp = try TempFolder()
        try temp.file("small.bin", kilobytes: 8)
        try temp.file("big/a.bin", kilobytes: 512)
        try temp.file("big/b.bin", kilobytes: 256)
        try temp.file("medium.bin", kilobytes: 128)

        let root = await scan(temp).node

        #expect(root.children.map(\.name) == ["big", "medium.bin", "small.bin"])
        #expect(root.size == root.children.reduce(0) { $0 + $1.size })
        #expect(root.size >= 904 * 1024)
        #expect(root.itemCount == 4)
    }

    @Test("AC-1: totals files below the parallel levels")
    func totalsDeepFolders() async throws {
        let temp = try TempFolder()
        try temp.file("1/2/3/4/5/deep.bin", kilobytes: 64)
        try temp.file("1/2/near.bin", kilobytes: 16)

        let result = await scan(temp)

        #expect(result.node.itemCount == 2)
        #expect(result.node.size >= 80 * 1024)
        #expect(result.largest.map(\.name) == ["deep.bin", "near.bin"])
    }

    @Test("AC-1: links each child to its parent")
    func linksParents() async throws {
        let temp = try TempFolder()
        try temp.file("a/b/c.bin")

        let root = await scan(temp).node
        let leaf = try #require(root.children.first?.children.first?.children.first)

        #expect(leaf.lineage.map(\.name) == [temp.url.lastPathComponent, "a", "b", "c.bin"])
    }

    @Test("AC-1: an empty folder has size 0 and no items")
    func emptyFolder() async throws {
        let root = await scan(try TempFolder()).node

        #expect(root.size == 0)
        #expect(root.itemCount == 0)
        #expect(root.children.isEmpty)
    }

    @Test("AC-1: progress counts every plain file")
    func reportsProgress() async throws {
        let temp = try TempFolder()
        try temp.file("a.bin")
        try temp.file("x/b.bin")
        try temp.file("x/y/z/c.bin")
        let progress = ScanProgress()

        let root = await scan(temp, progress: progress).node

        #expect(progress.snapshot.files == 3)
        #expect(progress.snapshot.bytes == root.size)
    }

    // MARK: AC-2 Options

    @Test("AC-2: hidden files count only when the option is on", arguments: [true, false])
    func hiddenFiles(include: Bool) async throws {
        let temp = try TempFolder()
        try temp.file(".hidden.bin")
        try temp.file("shown.bin")

        let names = await scan(temp, includeHidden: include).node.children.map(\.name)

        #expect(names.contains("shown.bin"))
        #expect(names.contains(".hidden.bin") == include)
    }

    @Test("AC-2: a bundle is one item only when the option is on", arguments: [true, false])
    func bundles(asFiles: Bool) async throws {
        let temp = try TempFolder()
        try temp.file("Demo.app/Contents/MacOS/Demo", kilobytes: 32)
        try temp.file("Demo.app/Contents/Info.plist")

        let result = await scan(temp, packagesAsFiles: asFiles)
        let app = try #require(result.node.children.first)

        #expect(app.name == "Demo.app")
        #expect(app.isPackage == asFiles)
        #expect(app.canOpen == !asFiles)
        #expect(app.size >= 36 * 1024)
        #expect(result.largest.map(\.name) == (asFiles ? ["Demo.app"] : ["Demo", "Info.plist"]))
    }

    @Test("AC-2: items past the limit become one aggregate entry")
    func childLimit() async throws {
        let temp = try TempFolder()
        for (index, size) in [64, 48, 32, 16, 8].enumerated() {
            try temp.file("file\(index).bin", kilobytes: size)
        }

        let root = await scan(temp, childLimit: 2).node
        let last = try #require(root.children.last)

        #expect(root.children.count == 3)
        #expect(last.isAggregate)
        #expect(last.itemCount == 3)
        #expect(last.name == "3 smaller items")
        #expect(root.size == root.children.reduce(0) { $0 + $1.size })
        #expect(root.itemCount == 5)
    }

    @Test("AC-2: the largest-files list keeps the biggest files up to its limit")
    func largestFilesLimit() async throws {
        let temp = try TempFolder()
        try temp.file("a.bin", kilobytes: 16)
        try temp.file("x/b.bin", kilobytes: 64)
        try temp.file("x/y/z/c.bin", kilobytes: 32)

        let largest = await scan(temp, largestFilesLimit: 2).largest

        #expect(largest.map(\.name) == ["b.bin", "c.bin"])
    }

    @Test("The last change covers bundles and items past the limit")
    func lastChange() async throws {
        let temp = try TempFolder()
        let old = Date(timeIntervalSince1970: 1_000_000_000), recent = Date(timeIntervalSince1970: 1_500_000_000)
        for path in ["box/big.bin", "box/tiny.bin", "Demo.app/Contents/x.bin"] {
            try temp.file(path, kilobytes: path.contains("big") ? 64 : 4)
        }
        func date(_ path: String, _ value: Date) throws {
            try FileManager.default.setAttributes([.modificationDate: value],
                                                  ofItemAtPath: temp.url.appendingPathComponent(path).path)
        }
        try date("box/big.bin", old); try date("box/tiny.bin", recent); try date("box", old)
        try date("Demo.app/Contents/x.bin", recent); try date("Demo.app/Contents", old); try date("Demo.app", old)

        let children = await scan(temp, childLimit: 1).node.children
        #expect(children.first?.name == "box")
        #expect(children.first?.lastChange == recent)
        let bundle = await scan(temp).node.children.first { $0.name == "Demo.app" }
        #expect(bundle?.modified == old)
        #expect(bundle?.lastChange == recent)
    }

    // MARK: AC-3 Skips

    @Test("AC-3: skips symbolic links")
    func skipsLinks() async throws {
        let temp = try TempFolder()
        let outside = try TempFolder()
        try outside.file("target.bin", kilobytes: 64)
        try temp.file("real.bin")
        try FileManager.default.createSymbolicLink(
            at: temp.url.appendingPathComponent("link"), withDestinationURL: outside.url)

        let root = await scan(temp).node

        #expect(root.children.map(\.name) == ["real.bin"])
    }

    @Test("AC-3: an unreadable folder has size 0 and doesn't stop the scan")
    func unreadableFolder() async throws {
        let temp = try TempFolder()
        try temp.file("open.bin")
        try temp.file("locked/secret.bin", kilobytes: 64)

        let root = try await temp.withLocked(["locked"]) { await scan(temp).node }

        #expect(root.children.map(\.name) == ["open.bin", "locked"])
        #expect(root.children.last?.size == 0)
        #expect(root.itemCount == 1)
    }

    // MARK: Skipped folders

    private func skipped(in temp: TempFolder) async -> Int {
        let progress = ScanProgress()
        let options = ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 100, largestFilesLimit: 10)
        _ = await DiskScanner(options: options, progress: progress).scan(root: temp.url)
        return progress.snapshot.skipped
    }

    @Test("Skipped: counts locked folders at every depth and inside bundles")
    func countsLockedFolders() async throws {
        let temp = try TempFolder()
        try temp.file("top/a.bin")
        try temp.file("one/two/three/deep/b.bin")
        try temp.file("Demo.app/Contents/c.bin")

        let count = try await temp.withLocked(["top", "one/two/three/deep", "Demo.app/Contents"]) {
            await skipped(in: temp)
        }

        #expect(count == 3)
    }

    @Test("Skipped: a readable folder, an empty folder, and a missing folder count as 0")
    func countsNothing() async throws {
        let temp = try TempFolder()
        try temp.file("a/b.bin")
        try temp.folder("empty")
        #expect(await skipped(in: temp) == 0)

        try FileManager.default.removeItem(at: temp.url)
        #expect(await skipped(in: temp) == 0)
    }
}

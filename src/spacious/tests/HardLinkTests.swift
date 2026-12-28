import Foundation
import Testing
@testable import Spacious

@Suite("Hard links")
struct HardLinkTests {
    private let scanner = DiskScanner(
        options: ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 100, largestFilesLimit: 100),
        progress: ScanProgress())

    private func link(_ source: URL, _ path: String, in temp: TempFolder) throws {
        let target = temp.url.appendingPathComponent(path)
        try FileManager.default.createDirectory(at: target.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try FileManager.default.linkItem(at: source, to: target)
    }

    @Test("Three names for one file count its size once")
    func countsOnce() async throws {
        let temp = try TempFolder()
        let file = try temp.file("a/file.bin", kilobytes: 64)
        try link(file, "b/deep/er/file.bin", in: temp)
        try link(file, "Demo.app/Contents/file.bin", in: temp)

        let result = await scanner.scan(root: temp.url)

        #expect(result.node.size == 64 * 1024)
        #expect(result.node.itemCount == 3)
        #expect(result.node.size == result.node.children.reduce(0) { $0 + $1.size })
    }

    @Test("Names in parallel branches count once")
    func parallelBranches() async throws {
        let temp = try TempFolder()
        let file = try temp.file("0/0/file.bin", kilobytes: 64)
        for branch in 1..<200 { try link(file, "\(branch % 20)/\(branch)/file.bin", in: temp) }

        let result = await scanner.scan(root: temp.url)

        #expect(result.node.size == 64 * 1024)
        #expect(result.node.itemCount == 200)
        #expect(result.largest.count == 1)
        #expect(result.largest.map(\.size) == [65_536])
    }

    @Test("Two files with the same content count twice")
    func separateFiles() async throws {
        let temp = try TempFolder()
        try temp.file("a.bin", kilobytes: 64)
        try temp.file("b.bin", kilobytes: 64)

        #expect(await scanner.scan(root: temp.url).node.size == 128 * 1024)
    }

    @Test("A file with its other name outside the scan counts as normal")
    func outsideName() async throws {
        let temp = try TempFolder()
        let outside = try TempFolder()
        try link(outside.file("file.bin", kilobytes: 64), "file.bin", in: temp)

        #expect(await scanner.scan(root: temp.url).node.size == 64 * 1024)
    }

    @Test("A second scan gives the same total")
    func repeatScan() async throws {
        let temp = try TempFolder()
        try link(temp.file("a.bin", kilobytes: 64), "b.bin", in: temp)

        let first = await scanner.scan(root: temp.url).node.size
        let second = await scanner.scan(root: temp.url).node.size
        #expect(first == 64 * 1024)
        #expect(second == first)
    }
}

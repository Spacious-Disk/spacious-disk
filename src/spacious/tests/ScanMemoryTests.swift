import Foundation
import Testing
@testable import Spacious

@Suite("Memory of a scan", .serialized)
struct ScanMemoryTests {
    private func scan(_ url: URL) async -> FileNode {
        await DiskScanner(
            options: ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 250, largestFilesLimit: 10),
            progress: ScanProgress()).scan(root: url).node
    }

    /// Other suites run at the same time, so the limit leaves room for their memory.
    @Test("The results hold a small record of each file")
    func smallRecords() async throws {
        let temp = try TempFolder()
        for folder in 0..<80 {
            let target = try temp.folder("folder \(folder)")
            for file in 0..<200 {
                FileManager.default.createFile(atPath: target.path + "/a file with a name \(file).txt", contents: nil)
            }
        }

        let before = mstats().bytes_used
        let root = await scan(temp.url)
        let after = mstats().bytes_used

        #expect(root.itemCount == 16_000)
        let each = (Int(after) - Int(before)) / 16_000
        #expect(each < 700, "Each file takes up \(each) bytes")
    }

    /// The scan folds the smallest items before it has seen them all.
    @Test("A crowded folder keeps its largest items and adds up the rest")
    func crowdedFolder() async throws {
        let temp = try TempFolder()
        for index in 1...120 { try temp.file("\(index).bin", kilobytes: index * 4) }

        let result = await DiskScanner(
            options: ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 3, largestFilesLimit: 2),
            progress: ScanProgress()).scan(root: temp.url)
        let root = result.node, rest = try #require(root.children.last)

        #expect(root.children.map(\.name) == ["120.bin", "119.bin", "118.bin", "117 smaller items"])
        #expect(result.largest.map(\.name) == ["120.bin", "119.bin"])
        #expect(root.itemCount == 120)
        #expect(rest.itemCount == 117)
        #expect(rest.isAggregate)
        #expect(rest.lastChange != nil)
        #expect(root.children.reduce(0) { $0 + $1.size } == root.size)
    }

    @Test("Each path in the results leads to its file")
    func paths() async throws {
        let temp = try TempFolder()
        let names = ["50% off #1?.txt", "caf\u{E9}.bin", "cafe\u{301} two.bin", "a:b.txt", "%20.txt", "Tool.app/Contents/tool", "in folder/deep.txt"]
        for name in names { try temp.file(name) }

        let root = await scan(temp.url)

        var pending = root.children, found = Set<String>()
        while let node = pending.popLast() {
            #expect(FileManager.default.fileExists(atPath: node.url.path), "\(node.name)")
            #expect(node.url.lastPathComponent == node.name)
            found.insert(node.name)
            pending += node.children
        }
        #expect(found == ["50% off #1?.txt", "caf\u{E9}.bin", "cafe\u{301} two.bin", "a:b.txt", "%20.txt", "Tool.app", "in folder", "deep.txt"])
    }
}

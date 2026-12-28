import Foundation
import Testing
@testable import Spacious

@Suite("REQ-002: FileNode.applyRemoval")
struct RemovalTests {
    private func scan(_ folder: TempFolder, childLimit: Int = 250) async -> DiskScanner.Partial {
        let options = ScanOptions(includeHidden: true, packagesAsFiles: true,
                                  childLimit: childLimit, largestFilesLimit: 200)
        return await DiskScanner(options: options, progress: ScanProgress()).scan(root: folder.url)
    }

    private func child(_ name: String, of node: FileNode) throws -> FileNode {
        try #require(node.children.first { $0.name == name })
    }

    // MARK: AC-1 Nested item

    @Test("AC-1: a nested file leaves every folder above it")
    func nestedFile() async throws {
        let temp = try TempFolder()
        try temp.file("a/b/gone.bin", kilobytes: 64)
        try temp.file("a/b/kept.bin", kilobytes: 16)
        try temp.file("a/other.bin", kilobytes: 8)
        let root = await scan(temp).node
        let a = try child("a", of: root)
        let b = try child("b", of: a)
        let gone = try child("gone.bin", of: b)
        let after: [Int64] = [root.size, a.size, b.size].map { $0 - gone.size }

        root.applyRemoval(ofPath: gone.url.path, bytes: gone.size)

        #expect([root.size, a.size, b.size] == after)
        #expect(root.itemCount == 2)
        #expect(a.itemCount == 2)
        #expect(b.itemCount == 1)
        #expect(b.children.map(\.name) == ["kept.bin"])
    }

    @Test("AC-1: a folder takes all of its items with it")
    func wholeFolder() async throws {
        let temp = try TempFolder()
        try temp.file("a/b/1.bin")
        try temp.file("a/b/2.bin")
        try temp.file("kept.bin")
        let root = await scan(temp).node
        let b = try child("b", of: child("a", of: root))

        root.applyRemoval(ofPath: b.url.path, bytes: b.size)

        #expect(root.itemCount == 1)
        #expect(root.size == root.children.reduce(0) { $0 + $1.size })
    }

    @Test("AC-1: an empty folder leaves the counts alone")
    func emptyFolder() async throws {
        let temp = try TempFolder()
        try temp.folder("empty")
        try temp.file("kept.bin")
        let root = await scan(temp).node
        let empty = try child("empty", of: root)

        root.applyRemoval(ofPath: empty.url.path, bytes: empty.size)

        #expect(root.children.map(\.name) == ["kept.bin"])
        #expect(root.itemCount == 1)
    }

    @Test("AC-1: a name that starts with another name stays")
    func sharedPrefix() async throws {
        let temp = try TempFolder()
        try temp.file("photo/1.bin", kilobytes: 64)
        try temp.file("photos/2.bin", kilobytes: 8)
        let root = await scan(temp).node
        let photos = try child("photos", of: root)

        root.applyRemoval(ofPath: photos.url.path, bytes: photos.size)

        #expect(root.children.map(\.name) == ["photo"])
    }

    @Test("AC-1: a folder that shrinks moves down the ranking")
    func reranks() async throws {
        let temp = try TempFolder()
        try temp.file("a/gone.bin", kilobytes: 64)
        try temp.file("a/kept.bin", kilobytes: 8)
        try temp.file("b.bin", kilobytes: 32)
        try temp.file("c.bin", kilobytes: 4)
        try temp.file("d.bin", kilobytes: 4)
        let root = await scan(temp, childLimit: 2).node
        let gone = try child("gone.bin", of: child("a", of: root))

        root.applyRemoval(ofPath: gone.url.path, bytes: gone.size)

        #expect(root.children.map(\.name) == ["b.bin", "a", "2 smaller items"])
    }

    // MARK: AC-2 Hidden item

    @Test("AC-2: a hidden file leaves the aggregate entry and every folder above it")
    func hiddenFile() async throws {
        let temp = try TempFolder()
        try temp.file("a/big.bin", kilobytes: 64)
        try temp.file("a/mid.bin", kilobytes: 32)
        try temp.file("a/small.bin", kilobytes: 8)
        let result = await scan(temp, childLimit: 1)
        let root = result.node
        let a = try child("a", of: root)
        let aggregate = try #require(a.children.last)
        let mid = try #require(result.largest.first { $0.name == "mid.bin" })
        let after: [Int64] = [root.size, a.size, aggregate.size].map { $0 - mid.size }

        root.applyRemoval(ofPath: mid.url.path, bytes: mid.size)

        #expect([root.size, a.size, aggregate.size] == after)
        #expect(root.itemCount == 2)
        #expect(a.itemCount == 2)
        #expect(aggregate.itemCount == 1)
    }

    @Test("AC-2: an aggregate entry goes when its last item goes")
    func lastHiddenFile() async throws {
        let temp = try TempFolder()
        try temp.file("big.bin", kilobytes: 64)
        try temp.file("small.bin", kilobytes: 8)
        let result = await scan(temp, childLimit: 1)
        let small = try #require(result.largest.last)

        result.node.applyRemoval(ofPath: small.url.path, bytes: small.size)

        #expect(result.node.children.map(\.name) == ["big.bin"])
        #expect(result.node.itemCount == 1)
    }

    // MARK: AC-3 Unknown path

    @Test("AC-3: a path that no folder holds changes nothing",
          arguments: ["missing.bin", "a/missing.bin", "a/kept.bin/inside", "../outside.bin"])
    func unknownPath(_ path: String) async throws {
        let temp = try TempFolder()
        try temp.file("a/kept.bin")
        let root = await scan(temp).node
        let size = root.size
        // Children carry the resolved path of the temporary folder.
        let base = try child("a", of: root).url.deletingLastPathComponent().path

        root.applyRemoval(ofPath: base + "/" + path, bytes: 1024)

        #expect(root.size == size)
        #expect(root.itemCount == 1)
        #expect(root.children.first?.size == size)
    }

    @Test("AC-3: a second removal of the same path changes nothing")
    func repeatedRemoval() async throws {
        let temp = try TempFolder()
        try temp.file("gone.bin", kilobytes: 16)
        try temp.file("kept.bin", kilobytes: 64)
        let root = await scan(temp).node
        let gone = try child("gone.bin", of: root)

        root.applyRemoval(ofPath: gone.url.path, bytes: gone.size)
        let size = root.size
        root.applyRemoval(ofPath: gone.url.path, bytes: gone.size)

        #expect(root.size == size)
        #expect(root.itemCount == 1)
    }
}

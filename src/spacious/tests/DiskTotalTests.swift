import CoreGraphics
import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Disk total")
struct DiskTotalTests {
    /// A made-up disk with 600 MB in use. The files in the test folder are far smaller.
    private static let disk = VolumeInfo(name: "Test disk", total: 1_000_000_000, available: 400_000_000)

    private func scan(_ temp: TempFolder, disk: VolumeInfo?) async throws -> ScanModel {
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in disk })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        return model
    }

    private func sum(_ folder: FileNode) -> Int64 { folder.children.reduce(0) { $0 + $1.size } }

    @Test("The items of a disk scan add up to Used")
    func addsUp() async throws {
        let temp = try TempFolder()
        try temp.file("a/one.bin", kilobytes: 64)
        try temp.file("two.bin", kilobytes: 32)
        let found = try #require(try await scan(temp, disk: nil).root).size
        let model = try await scan(temp, disk: Self.disk)
        let root = try #require(model.root)

        #expect(root.size == Self.disk.used)
        #expect(sum(root) == Self.disk.used)
        let unknown = try #require(root.children.first { $0.isUnknown })
        #expect(unknown.size == Self.disk.used - found)
        #expect(root.children.first == unknown, "The list ranks it by size")
        #expect(model.disk?.available == Self.disk.available)
    }

    @Test("A folder scan holds the found files only")
    func folderScan() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin", kilobytes: 64)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        let root = try #require(model.root)
        #expect(model.disk == nil)
        #expect(!root.children.contains { $0.isUnknown })
        #expect(root.size == sum(root))
    }

    @Test("A disk with less in use than the scan found gets no Unknown item")
    func noNegative() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin", kilobytes: 64)
        let tiny = VolumeInfo(name: "Tiny", total: 2_000, available: 1_000)
        let root = try #require(try await scan(temp, disk: tiny).root)
        #expect(!root.children.contains { $0.isUnknown })
        #expect(root.size == sum(root))
    }

    @Test("A move to the Trash leaves Used as it is")
    func trash() async throws {
        let temp = try TempFolder()
        try temp.file("a/one.bin", kilobytes: 64)
        try temp.file("two.bin", kilobytes: 32)
        let model = try await scan(temp, disk: Self.disk)
        let root = try #require(model.root)
        let before = try #require(root.children.first { $0.isUnknown }).size
        let item = try #require(root.children.first { $0.name == "a" }?.children.first)

        #expect(model.moveToTrash([(url: item.url, size: item.size)]).isEmpty)
        #expect(root.size == Self.disk.used)
        #expect(sum(root) == Self.disk.used)
        #expect(root.children.first { $0.isUnknown }?.size == before + item.size)
    }

    @Test("If the app can't read the disk after a removal, it keeps the last figures")
    func diskGone() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin", kilobytes: 64)
        // The start and the end of the scan read the disk, and then it goes.
        var answers: [VolumeInfo?] = [Self.disk, Self.disk, nil]
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in },
                              readDisk: { _ in answers.removeFirst() })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        let root = try #require(model.root)
        let item = try #require(root.children.first { $0.isItem })

        #expect(model.moveToTrash([(url: item.url, size: item.size)]).isEmpty)
        #expect(model.disk?.used == Self.disk.used)
        #expect(sum(root) == Self.disk.used)
    }

    @Test("The Unknown item has its own segment, whatever its size")
    func segment() async throws {
        let temp = try TempFolder()
        for i in 1...12 { try temp.file("folder\(i)/a.bin", kilobytes: 16 * i) }
        let found = try #require(try await scan(temp, disk: nil).root).size
        let disk = VolumeInfo(name: "Nearly known", total: found + 4_096, available: 0)
        let root = try #require(try await scan(temp, disk: disk).root)
        let unknown = try #require(root.children.first { $0.isUnknown })
        let slices = ChartSlices(folder: root)

        #expect(slices.all.contains { $0.id == unknown.url.path && $0.size == unknown.size })
        #expect(slices.all.reduce(0) { $0 + $1.size } == root.size)
        #expect(slices.slice(for: unknown.url.path)?.id == unknown.url.path)
    }

    @Test("The Unknown item offers no action")
    func noAction() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin")
        let root = try #require(try await scan(temp, disk: Self.disk).root)
        let unknown = try #require(root.children.first { $0.isUnknown })
        #expect(!unknown.canOpen)
        #expect(!unknown.isItem)
        #expect(root.applyRemoval(ofPath: unknown.url.path, bytes: unknown.size) == nil)
    }

    @Test("Used and Available add up to the size of the startup disk")
    func startupDisk() throws {
        let disk = try #require(VolumeInfo(at: URL(fileURLWithPath: "/")))
        #expect(disk.used + disk.available == disk.total)
        #expect(disk.used > 0)
        #expect(VolumeInfo(at: FileManager.default.temporaryDirectory) == nil, "A folder is not a disk")
    }
}

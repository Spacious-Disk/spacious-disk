import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("System volumes")
struct SystemVolumesTests {
    private func root(found: Int64) -> FileNode {
        let base = URL(fileURLWithPath: "/")
        let file = FileNode(url: base.appendingPathComponent("file"), isDirectory: false, modified: nil,
                            size: found, itemCount: 1)
        return FileNode(url: base, isDirectory: true, modified: nil, size: found, itemCount: 1, children: [file])
    }

    @Test("The volumes and the rest have an item each")
    func twoItems() throws {
        let root = root(found: 600)
        root.account(forUsed: 1_000, systemVolumes: 300)

        #expect(root.children.map(\.name) == ["file", "macOS system volumes", "No permission or unidentified"])
        #expect(root.children.map(\.size) == [600, 300, 100])
        #expect(root.size == 1_000)
        let hasAction = root.children.dropFirst().contains { $0.isItem || $0.canOpen }
        #expect(!hasAction)
        #expect(ChartSlices(folder: root).all.map(\.size) == [600, 300, 100])
    }

    @Test("The items add up when the gap is smaller than the volumes")
    func smallGap() {
        let root = root(found: 900)
        root.account(forUsed: 1_000, systemVolumes: 300)
        #expect(root.children.map(\.size) == [900, 100])
        #expect(!root.children.contains { $0.isUnknown })
    }

    @Test("New figures replace the old ones")
    func update() {
        let root = root(found: 600)
        root.account(forUsed: 1_000, systemVolumes: 300)
        root.account(forUsed: 1_200, systemVolumes: 200)
        #expect(root.children.map(\.size) == [600, 400, 200])
        root.account(forUsed: 500, systemVolumes: 200)
        #expect(root.children.map(\.size) == [600])
        #expect(root.size == 600)
    }

    @Test("The sum covers each macOS volume on the startup disk once, and no other volume")
    func rightVolumes() {
        let mounts: [VolumeInfo.Mount] = [
            .init(device: "/dev/disk3s1s1", path: "/"),
            .init(device: "/dev/disk3s1", path: "/System/Volumes/Update/mnt1"),
            .init(device: "/dev/disk3s5", path: "/System/Volumes/Data"),
            .init(device: "/dev/disk3s6", path: "/System/Volumes/VM"),
            .init(device: "/dev/disk3s2", path: "/System/Volumes/Preboot"),
            .init(device: "/dev/disk3s2", path: "/System/Volumes/Preboot/again"),
            .init(device: "/dev/disk3s3", path: "/Volumes/Recovery"),
            .init(device: "/dev/disk3s7", path: "/Volumes/Mine"),
            .init(device: "/dev/disk1s3", path: "/System/Volumes/Hardware"),
            .init(device: "/dev/disk31s2", path: "/System/Volumes/Other"),
            .init(device: "devfs", path: "/dev"),
        ]
        #expect(VolumeInfo.systemVolumes(in: mounts) == ["/System/Volumes/VM", "/System/Volumes/Preboot", "/Volumes/Recovery"])
    }

    @Test("The startup disk reports space that fits inside Used")
    func startupDisk() throws {
        let disk = try #require(VolumeInfo.startupDisk())
        #expect(disk.systemVolumes >= 0)
        #expect(disk.systemVolumes < disk.used)
    }
}

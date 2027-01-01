import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Disk first")
struct DiskFirstTests {
    @Test("A new window starts on the startup disk")
    func firstLocation() {
        #expect(Location.first == .startupDisk)
        #expect(ScanModel(location: .first).phase == .idle, "The scan waits for a click")
    }

    @Test("The startup disk has its real name everywhere")
    func realName() throws {
        let root = URL(fileURLWithPath: "/")
        let name = try #require(try root.resourceValues(forKeys: [.volumeLocalizedNameKey]).volumeLocalizedName)
        #expect(Location.startupDisk.title == name)
        #expect(FileNode(url: root, isDirectory: true, modified: nil, size: 0, itemCount: 0).name == name)
    }
}

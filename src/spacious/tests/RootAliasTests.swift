import Foundation
import Testing
@testable import Spacious

/// macOS lists the startup disk again as /.nofollow. These tests read the names at the
/// top of the disk, and never scan it.
@Suite("Second name of the startup disk")
struct RootAliasTests {
    private static let root = URL(fileURLWithPath: "/")
    private static let hasAlias = FileManager.default.fileExists(atPath: "/.nofollow/")

    @Test("The scan knows the second name of the disk, as macOS lists it", .enabled(if: hasAlias))
    func secondName() throws {
        let entries = try FileManager.default.contentsOfDirectory(at: Self.root, includingPropertiesForKeys: nil)
        let repeats = entries.filter { DiskScanner.isSameFolder($0, Self.root) }
        #expect(repeats.map(\.lastPathComponent) == [".nofollow"])
        // The scan builds the path again from the name.
        #expect(DiskScanner.isSameFolder(Self.root.appendingPathComponent(".nofollow", isDirectory: true), Self.root))
    }

    @Test("Two paths to one folder are the same folder", .enabled(if: hasAlias))
    func twoPaths() throws {
        let temp = try TempFolder()
        let real = temp.url.resolvingSymlinksInPath().path
        let path = real.hasPrefix("/private") ? real : "/private" + real
        #expect(DiskScanner.isSameFolder(URL(fileURLWithPath: "/.nofollow" + path), temp.url))
    }

    @Test("Other folders stay in the scan")
    func otherFolders() async throws {
        let temp = try TempFolder()
        try temp.file("a/one.bin", kilobytes: 64)
        try temp.file(".nofollow/two.bin", kilobytes: 32)
        let scanner = DiskScanner(
            options: ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 100, largestFilesLimit: 100),
            progress: ScanProgress())

        let root = await scanner.scan(root: temp.url).node

        #expect(root.children.map(\.name) == ["a", ".nofollow"])
        #expect(root.size == 96 * 1024)
        #expect(!DiskScanner.isSameFolder(temp.url.appendingPathComponent("missing"), temp.url))
    }
}

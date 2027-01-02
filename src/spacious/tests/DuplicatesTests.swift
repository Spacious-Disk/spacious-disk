import Foundation
import Testing
@testable import Spacious

@MainActor @Suite("Duplicates") struct DuplicatesTests {
    private func write(_ temp: TempFolder, _ path: String, seed: UInt8, kilobytes: Int = 64, change: Int? = nil) throws -> URL {
        let url = temp.url.appendingPathComponent(path)
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        var data = Data((0..<kilobytes * 1_024).map { UInt8(truncatingIfNeeded: $0 &* 31 &+ Int(seed)) })
        if let change { data[change] ^= 0xFF }
        try data.write(to: url)
        return url
    }

    private func root(_ temp: TempFolder, childLimit: Int = 250) async -> FileNode {
        let options = ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: childLimit, largestFilesLimit: 50)
        return await DiskScanner(options: options, progress: ScanProgress()).scan(root: temp.url).node
    }

    private func find(_ temp: TempFolder, childLimit: Int = 250, everywhere: Bool = false) async throws -> [Duplicates.Group] {
        let node = await root(temp, childLimit: childLimit)
        let scope = Duplicates.Scope(minimumSize: 8_192, everywhere: everywhere,
                                     library: temp.url.appendingPathComponent("Library"))
        return try await Duplicates.find(in: node, scope: scope, progress: Duplicates.Progress())
    }

    private func names(_ groups: [Duplicates.Group]) -> [[String]] {
        groups.map { $0.copies.map(\.url.lastPathComponent).sorted() }
    }

    @Test("Only files with the same content form a group") func content() async throws {
        let temp = try TempFolder()
        _ = try write(temp, "a/one.bin", seed: 1)
        _ = try write(temp, "b/two.dat", seed: 1)
        _ = try write(temp, "c/three.bin", seed: 2)
        _ = try write(temp, "middle.bin", seed: 1, change: 30_000)
        _ = try write(temp, "end.bin", seed: 1, change: 65_535)
        _ = try write(temp, "small1", seed: 9, kilobytes: 4)
        _ = try write(temp, "small2", seed: 9, kilobytes: 4)
        let groups = try await find(temp)
        #expect(names(groups) == [["one.bin", "two.dat"]])
        #expect(groups.first?.size == 65_536)
    }

    @Test("A crowded folder gives up its folded files too") func folded() async throws {
        let temp = try TempFolder()
        for index in 0..<12 { _ = try write(temp, "many/f\(index)", seed: 7) }
        for index in 0..<4 { _ = try write(temp, "many/sub\(index)/deep", seed: 7) }
        let groups = try await find(temp, childLimit: 2)
        #expect(groups.map(\.copies.count) == [16])
    }

    @Test("Hard links, links, bundles, and closed folders stay out") func leftOut() async throws {
        let temp = try TempFolder()
        let manager = FileManager.default
        let original = try write(temp, "original.bin", seed: 3)
        try manager.linkItem(at: original, to: temp.url.appendingPathComponent("hard.bin"))
        try manager.createSymbolicLink(at: temp.url.appendingPathComponent("soft.bin"), withDestinationURL: original)
        _ = try write(temp, "Tool.app/Contents/original.bin", seed: 3)
        _ = try write(temp, "readonly/original.bin", seed: 3)
        let closed = temp.url.appendingPathComponent("readonly").path
        try manager.setAttributes([.posixPermissions: 0o500], ofItemAtPath: closed)
        defer { try? manager.setAttributes([.posixPermissions: 0o700], ofItemAtPath: closed) }
        #expect(try await find(temp).isEmpty)
    }

    @Test("The Library and hidden folders need the user's consent") func scope() async throws {
        let temp = try TempFolder()
        _ = try write(temp, "a.bin", seed: 4)
        _ = try write(temp, "Library/a.bin", seed: 4)
        _ = try write(temp, ".cache/a.bin", seed: 4)
        _ = try write(temp, ".Trash/a.bin", seed: 4)
        #expect(try await find(temp).isEmpty)
        #expect(try await find(temp, everywhere: true).map(\.copies.count) == [3])
    }

    @Test("A clone frees no space, and a real copy does") func clones() async throws {
        let temp = try TempFolder()
        let first = try write(temp, "first.bin", seed: 5)
        try FileManager.default.copyItem(at: first, to: temp.url.appendingPathComponent("clone.bin"))
        _ = try write(temp, "real.bin", seed: 5)
        let copies = try #require(try await find(temp).first).copies
        let gain = Dictionary(uniqueKeysWithValues: copies.map { ($0.url.lastPathComponent, $0.ownBytes) })
        #expect(gain["clone.bin"] == 0)
        #expect(gain["first.bin"] == 0)
        #expect(gain["real.bin"] == 65_536)
    }

    @Test("The user can't select every copy") func lastCopy() async throws {
        let temp = try TempFolder()
        for (index, name) in ["a", "b", "c"].enumerated() {
            let url = try write(temp, name, seed: 6)
            try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSince1970: Double(index) * 1_000)],
                                                  ofItemAtPath: url.path)
        }
        let search = DuplicateSearch()
        search.show(try await find(temp))
        let group = try #require(search.groups.first)
        func copy(_ name: String) -> Duplicates.Copy { group.copies.first { $0.url.lastPathComponent == name }! }

        search.selectExtras(keep: .newest)
        #expect(search.selection == [copy("a").id, copy("b").id])
        #expect(!search.canSelect(copy("c"), in: group))
        search.toggle(copy("c"), in: group)
        #expect(!search.selection.contains(copy("c").id))
        search.selectExtras(keep: .oldest)
        #expect(search.selection == [copy("b").id, copy("c").id])
        #expect(search.selectedBytes == 131_072)
        search.toggle(copy("b"), in: group)
        #expect(search.selection == [copy("c").id])
    }

    @Test("A changed file stays, and so does a group without a copy to keep") func changed() async throws {
        let temp = try TempFolder()
        for name in ["a1", "a2", "a3"] { _ = try write(temp, name, seed: 1) }
        for name in ["b1", "b2"] { _ = try write(temp, name, seed: 2, kilobytes: 32) }
        let search = DuplicateSearch()
        search.show(try await find(temp))
        func pick(_ name: String) throws {
            for group in search.groups { for copy in group.copies where copy.url.lastPathComponent == name { search.toggle(copy, in: group) } }
        }
        try pick("a1"); try pick("a2"); try pick("b1")
        _ = try write(temp, "a1", seed: 8, kilobytes: 65)
        try FileManager.default.removeItem(at: temp.url.appendingPathComponent("b2"))
        let checked = search.checkedSelection()
        #expect(checked.items.map(\.url.lastPathComponent) == ["a2"])
        #expect(checked.skipped.count == 2)
    }

    @Test("A move to the Trash drops the copy, and a group with one copy goes away") func drop() async throws {
        let temp = try TempFolder()
        for name in ["a", "b"] { _ = try write(temp, name, seed: 6) }
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil })
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        model.duplicates.show(try await find(temp))
        #expect(model.duplicates.groups.count == 1)

        // The copy to keep is gone, so the move doesn't take the last one.
        model.duplicates.selectExtras(keep: .newest)
        let extra = try #require(model.duplicates.groups[0].copies.first)
        let kept = try #require(model.duplicates.groups[0].copies.last)
        try FileManager.default.moveItem(at: kept.url, to: temp.url.appendingPathComponent("elsewhere"))
        #expect(model.moveToTrash([(extra.url, 65_536)]).count == 1)
        #expect(model.duplicates.groups.count == 1)
        try FileManager.default.moveItem(at: temp.url.appendingPathComponent("elsewhere"), to: kept.url)
        model.duplicates.clearSelection()

        _ = model.moveToTrash([(temp.url.appendingPathComponent("a"), 65_536)])
        #expect(model.duplicates.groups.isEmpty)
        #expect(model.duplicates.selection.isEmpty)
    }
}

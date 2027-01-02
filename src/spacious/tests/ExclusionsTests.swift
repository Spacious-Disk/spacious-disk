import Foundation
import Testing
@testable import Spacious

@MainActor @Suite("Exclusions") struct ExclusionsTests {
    private func scan(_ temp: TempFolder, _ rules: String) async -> (names: Set<String>, size: Int64, excluded: Int, largest: [String]) {
        var options = ScanOptions(includeHidden: true, packagesAsFiles: true, childLimit: 100, largestFilesLimit: 100)
        options.exclusions = Exclusions(rules)
        let progress = ScanProgress()
        let result = await DiskScanner(options: options, progress: progress).scan(root: temp.url)
        var names = Set<String>(), pending = [result.node]
        while let next = pending.popLast() { for child in next.children { names.insert(child.name); pending.append(child) } }
        return (names, result.node.size, progress.excluded, result.largest.map(\.name))
    }

    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file("web/node_modules/lib/a.js", kilobytes: 8)
        try temp.file("web/deep/er/node_modules/b.js", kilobytes: 8)
        try temp.file("web/page.html", kilobytes: 4)
        try temp.file("one.TMP", kilobytes: 4)
        try temp.file("backup/old/c.bin", kilobytes: 16)
        try temp.file("other/backup/d.bin", kilobytes: 4)
        try temp.file("Tool.app/Contents/x.tmp", kilobytes: 12)
        return temp
    }

    @Test("A name rule works at every level, and never inside a bundle") func names() async throws {
        let temp = try sample()
        let all = await scan(temp, "")
        #expect(all.excluded == 0)
        let found = await scan(temp, "node_modules\n*.tmp\n")
        #expect(found.names.isDisjoint(with: ["node_modules", "a.js", "b.js", "one.TMP"]))
        #expect(found.names.isSuperset(of: ["page.html", "er", "c.bin", "Tool.app"]))
        #expect(!found.largest.contains("a.js"))
        #expect(found.excluded == 3)
        #expect(all.size - found.size == 20 * 1_024)
    }

    @Test("A path rule leaves out one folder") func path() async throws {
        let temp = try sample()
        let found = await scan(temp, temp.url.path + "/backup/")
        #expect(!found.names.contains("c.bin"))
        #expect(found.names.contains("d.bin"))
        #expect(found.excluded == 1)
        // The user asked for this folder, so a rule for it has no effect.
        #expect(await scan(temp, temp.url.path).names.contains("c.bin"))
    }

    @Test("The rules clean up what the user typed") func parse() {
        #expect(Exclusions.lines("  a \n\n*.tmp\na\n~/x\n") == ["a", "*.tmp", "~/x"])
        let rules = Exclusions("~/Library/Caches\nfile?.log\n[ab]")
        let home = FileManager.default.homeDirectoryForCurrentUser.path
        #expect(rules.skips("caches", in: home + "/Library"))
        #expect(!rules.skips("Caches", in: home))
        #expect(rules.skips("File1.log", in: "/"))
        #expect(!rules.skips("file10.log", in: "/"))
        #expect(rules.skips("[ab]", in: "/") && !rules.skips("a", in: "/"), "A bracket has no special meaning")
        #expect(Exclusions("").isEmpty && !rules.isEmpty)
        #expect(Exclusions.adding("/a", to: "b") == "b\n/a")
        #expect(Exclusions.adding("b", to: "b") == "b")
    }

    @Test("The results know how many items the scan left out, also after a restart") func notice() async throws {
        let temp = try sample(), home = try TempFolder()
        let store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
        var options = ScanOptions.current
        options.exclusions = Exclusions("backup")
        let first = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil }, store: store, options: { options })
        first.start()
        while first.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        await first.saving?.value
        #expect(first.excluded == 2)
        let second = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil }, store: store)
        await second.restore()
        #expect(second.excluded == 2)
        #expect(ExclusionsNotice.title(for: 0) == nil)
        #expect(ExclusionsNotice.title(for: 2) == "The scan left out 2 items")
    }
}

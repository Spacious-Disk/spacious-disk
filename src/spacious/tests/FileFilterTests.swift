import Foundation
import Testing
@testable import Spacious

@Suite("File filter")
struct FileFilterTests {
    private static let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func file(_ path: String, daysOld: Double? = 0, isPackage: Bool = false) -> LargeFile {
        LargeFile(url: URL(fileURLWithPath: path), size: 1,
                  modified: daysOld.map { Self.now.addingTimeInterval(-$0 * 86_400) }, isPackage: isPackage)
    }

    private func names(_ filter: FileFilter, _ files: [LargeFile]) -> [String] {
        filter.apply(to: files, now: Self.now).map { $0.name }
    }

    @Test("Each extension has the right kind", arguments: [
        ("film.mov", .video), ("film.mp4", .video), ("film.mkv", .video), ("photo.heic", .image), ("photo.jpg", .image),
        ("song.mp3", .audio), ("song.wav", .audio), ("old.zip", .archive), ("old.dmg", .archive), ("old.iso", .archive),
        ("old.7z", .archive), ("paper.pdf", .document), ("notes.txt", .document), ("sheet.xlsx", .document),
        ("Tool.app", .app), ("data.unknownkind", .other), ("noextension", .other),
    ] as [(String, FileFilter.Kind)])
    func kinds(name: String, kind: FileFilter.Kind) {
        #expect(FileFilter.Kind(of: file("/x/" + name)) == kind)
    }

    @Test("An empty filter keeps every file in order")
    func off() {
        let files = [file("/a/b.mov"), file("/a/a.zip", daysOld: nil)]
        #expect(!FileFilter().isOn)
        #expect(names(FileFilter(), files) == ["b.mov", "a.zip"])
        #expect(!FileFilter(text: "  ").isOn, "Spaces are no filter")
    }

    @Test("The text matches a name or a folder, whatever the case and the accents")
    func text() {
        let files = [file("/Films/one.mov"), file("/x/Café.zip"), file("/x/other.bin")]
        #expect(names(FileFilter(text: "films"), files) == ["one.mov"])
        #expect(names(FileFilter(text: "cafe"), files) == ["Café.zip"])
    }

    @Test("The age counts from the last change")
    func age() {
        let files = [file("/new", daysOld: 10), file("/half", daysOld: 200), file("/old", daysOld: 800), file("/undated", daysOld: nil)]
        #expect(names(FileFilter(age: .sixMonths), files) == ["half", "old"])
        #expect(names(FileFilter(age: .twoYears), files) == ["old"])
    }

    @Test("A file must match every part")
    func together() {
        let files = [file("/f/trip.mov", daysOld: 400), file("/f/trip.zip", daysOld: 400), file("/f/trip two.mov"), file("/f/x.mov", daysOld: 400)]
        #expect(names(FileFilter(text: "trip", kind: .video, age: .oneYear), files) == ["trip.mov"])
    }

    @Test("A hidden file leaves the selection")
    func hidden() {
        let files = [file("/f/a.mov"), file("/f/b.zip")]
        let picked = FileFilter(kind: .video).apply(to: files, now: Self.now, selection: ["/f/a.mov", "/f/b.zip"])
        #expect(picked.map { $0.name } == ["a.mov"])
    }
}

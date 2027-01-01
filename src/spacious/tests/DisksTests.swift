import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("External disks")
struct DisksTests {
    private func volume(_ path: String, local: Bool = true, visible: Bool = true,
                        readOnly: Bool = false) -> Disks.Volume {
        Disks.Volume(url: URL(fileURLWithPath: path, isDirectory: true), isLocal: local, isVisible: visible, isReadOnly: readOnly)
    }

    @Test("The list holds local disks that the user can change, in order of their name")
    func rightDisks() {
        let list = Disks.locations(from: [
            volume("/"), volume("/Volumes/Work"), volume("/Volumes/Archive"),
            volume("/Volumes/Share", local: false), volume("/Volumes/Hidden", visible: false),
            volume("/Volumes/Installer", readOnly: true),
        ])
        #expect(list.map { $0.title } == ["Archive", "Work"])
        #expect(list.allSatisfy { $0.symbol == "externaldrive" })
        #expect(Location.custom(URL(fileURLWithPath: "/Volumes/Work/folder")).symbol == "folder")
    }

    @Test("A disk from the folder picker is the disk in the list")
    func sameDisk() {
        let listed = Disks.locations(from: [volume("/Volumes/Work")])
        let picked = URL(fileURLWithPath: "/Volumes/Work", isDirectory: false)
        #expect(Disks.location(for: picked, in: listed) == listed.first)
        #expect(Disks.location(for: URL(fileURLWithPath: "/"), in: listed) == .startupDisk)
        let folder = URL(fileURLWithPath: "/Volumes/Work/folder")
        #expect(Disks.location(for: folder, in: listed) == .custom(folder))
    }

    @Test("When a disk goes away, its scan stops and its results go")
    func goneDisk() async throws {
        let temp = try TempFolder()
        try temp.file("a.bin")
        let store = SessionStore { ScanModel(location: $0, moveItem: { _ in }) }
        let location = Location.custom(temp.url)
        let model = store.session(for: location)
        model.start()
        store.forget(location)
        #expect(!model.isScanning)
        #expect(store.session(for: location) !== model)
        #expect(store.session(for: location).phase == .idle)
    }
}

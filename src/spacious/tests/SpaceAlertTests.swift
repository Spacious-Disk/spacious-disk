import Foundation
import Testing
@testable import Spacious

@MainActor @Suite("Space alert") struct SpaceAlertTests {
    private let gb: Int64 = 1_000_000_000
    private let work = Location.custom(URL(fileURLWithPath: "/Volumes/Work", isDirectory: true))
    private func disk(_ total: Int64, _ available: Int64) -> VolumeInfo {
        VolumeInfo(name: "Disk", total: total * gb, available: available * gb)
    }

    @Test("A disk is low below the limit, or below a tenth of a small disk") func limit() {
        #expect(SpaceAlert.isLow(disk(500, 9), limit: 10 * gb))
        #expect(!SpaceAlert.isLow(disk(500, 10), limit: 10 * gb))
        #expect(!SpaceAlert.isLow(disk(32, 5), limit: 10 * gb))
        #expect(SpaceAlert.isLow(disk(32, 3), limit: 10 * gb))
        #expect(!SpaceAlert.isLow(disk(500, 0), limit: 0), "A limit of 0 turns the alert off")
    }

    @Test("Each low disk gives one notification until it recovers") func once() {
        var space: [Location: VolumeInfo] = [.startupDisk: disk(500, 9), work: disk(1_000, 400)]
        var sent: [String] = []
        let alert = SpaceAlert(readDisk: { space[$0] }, notify: { sent.append($0) })
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        #expect(alert.low.map(\.location) == [.startupDisk])
        #expect(sent.count == 1 && sent[0].contains("9 GB"))
        // A little above the limit isn't a recovery.
        space[.startupDisk] = disk(500, 10)
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        #expect(alert.low.isEmpty)
        space[.startupDisk] = disk(500, 9)
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        #expect(sent.count == 1)
        space[.startupDisk] = disk(500, 20)
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        space[.startupDisk] = disk(500, 5)
        alert.check([.startupDisk, work], limit: 10 * gb, notifies: true)
        #expect(sent.count == 2)
    }

    @Test("A hidden notice comes back after the disk was fine again") func hide() {
        var space: [Location: VolumeInfo] = [.startupDisk: disk(500, 9)]
        let alert = SpaceAlert(readDisk: { space[$0] }, notify: { _ in Issue.record("The setting is off") })
        func check() { alert.check([.startupDisk], limit: 10 * gb, notifies: false) }
        check()
        alert.hide(.startupDisk)
        #expect(alert.low.isEmpty)
        check()
        #expect(alert.low.isEmpty)
        space[.startupDisk] = disk(500, 50); check()
        space[.startupDisk] = disk(500, 8); check()
        #expect(alert.low.count == 1)
        // A disk that went away has no notice.
        alert.check([], limit: 10 * gb, notifies: false)
        #expect(alert.low.isEmpty)
    }
}

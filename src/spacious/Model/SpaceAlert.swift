import Foundation
import Observation
import UserNotifications

/// Watches the disks for a lack of space while the app runs (ADR-0039).
@MainActor @Observable
final class SpaceAlert {
    struct LowDisk: Identifiable, Equatable {
        let location: Location
        let name: String
        let available: Int64
        var id: Location { location }
    }

    /// The low disks whose notice the user didn't hide.
    private(set) var low: [LowDisk] = []

    /// Disks that had their notification, or whose notice the user hid. Each one leaves the
    /// set when it has clearly more space again.
    @ObservationIgnored private var notified = Set<Location>()
    @ObservationIgnored private var hidden = Set<Location>()
    @ObservationIgnored private let readDisk: (Location) -> VolumeInfo?
    @ObservationIgnored private let notify: (String) -> Void

    init(readDisk: @escaping (Location) -> VolumeInfo? = { VolumeInfo(at: $0.url) },
         notify: @escaping (String) -> Void = SpaceAlert.send) {
        self.readDisk = readDisk
        self.notify = notify
    }

    /// A small disk would always be below a limit for a large one, so a tenth of it counts.
    /// `margin` raises the limit, in percent.
    nonisolated static func isLow(_ disk: VolumeInfo, limit: Int64, margin: Int64 = 0) -> Bool {
        disk.available < min(limit, disk.total / 10) / 100 * (100 + margin)
    }

    func check(_ locations: [Location], limit: Int64, notifies: Bool) {
        var found: [LowDisk] = []
        for location in locations {
            guard let disk = readDisk(location) else { continue }
            guard Self.isLow(disk, limit: limit) else {
                // The margin stops a disk near the limit from warning again and again.
                if !Self.isLow(disk, limit: limit, margin: 20) {
                    notified.remove(location)
                    hidden.remove(location)
                }
                continue
            }
            if notifies, notified.insert(location).inserted {
                notify("\(disk.name) has \(disk.available.bytes) left.")
            }
            if !hidden.contains(location) {
                found.append(LowDisk(location: location, name: disk.name, available: disk.available))
            }
        }
        if found != low { low = found }
    }

    func hide(_ location: Location) {
        hidden.insert(location)
        low.removeAll { $0.location == location }
    }

    // MARK: Notifications of macOS

    /// A program without a bundle, such as one from `swift run`, has no notification center.
    private nonisolated static var center: UNUserNotificationCenter? {
        Bundle.main.bundleIdentifier != nil && Bundle.main.bundlePath.hasSuffix(".app") ? .current() : nil
    }

    nonisolated static func send(_ text: String) {
        let content = UNMutableNotificationContent()
        content.title = "Little space left"
        content.body = text
        center?.add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil))
    }

    /// Asks the user once. Returns false if they said no.
    nonisolated static func askForPermission() async -> Bool {
        guard let center else { return false }
        return (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
    }
}

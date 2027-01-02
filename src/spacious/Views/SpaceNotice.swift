import AppKit
import SwiftUI

/// Names each disk with little space left (ADR-0039).
struct SpaceNotice: View {
    let alert: SpaceAlert
    let selected: Location?
    let show: (Location) -> Void

    var body: some View {
        if !alert.low.isEmpty {
            VStack(spacing: 8) {
                ForEach(alert.low) { disk in
                    NoticeCard(symbol: "externaldrive.badge.exclamationmark",
                               title: "\(disk.name) has \(disk.available.bytes) left",
                               detail: "Scan the disk to see what takes up the space.") {
                        if selected != disk.location { Button("Show Disk") { show(disk.location) } }
                        Button("Hide") { withAnimation(.smooth) { alert.hide(disk.location) } }
                            .help("Hide this until the disk has more space and runs low again")
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.top, 14)
        }
    }
}

/// Checks the disks at the start, every 5 minutes, and when the user returns to the app.
struct SpaceWatch: ViewModifier {
    let alert: SpaceAlert
    let disks: [Location]
    @AppStorage(SettingsKey.lowSpaceLimit) private var limit = 10
    @AppStorage(SettingsKey.notifyLowSpace) private var notifies = false

    /// The check starts again for each change of these.
    private struct Request: Equatable {
        let disks: [Location]
        let limit: Int
        let notifies: Bool
    }

    func body(content: Content) -> some View {
        content
            .task(id: Request(disks: disks, limit: limit, notifies: notifies)) {
                while !Task.isCancelled {
                    check()
                    try? await Task.sleep(for: .seconds(300))
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in check() }
    }

    private func check() {
        withAnimation(.smooth) {
            alert.check([.startupDisk] + disks, limit: Int64(limit) * 1_000_000_000, notifies: notifies)
        }
    }
}

/// The limit and the notification, in the general settings.
struct SpaceSettings: View {
    @AppStorage(SettingsKey.lowSpaceLimit) private var limit = 10
    @AppStorage(SettingsKey.notifyLowSpace) private var notifies = false
    @State private var isRefused = false

    var body: some View {
        Section {
            Picker("Warn when a disk has less than", selection: $limit) {
                Text("Never").tag(0)
                ForEach([5, 10, 20, 50, 100], id: \.self) { Text("\($0) GB").tag($0) }
            }
            Toggle(isOn: Binding(get: { notifies }, set: change)) {
                Text("Also send a notification")
                Text("The app checks the disks while it runs.")
            }
            .disabled(limit == 0)
            if isRefused {
                Text("Allow notifications for Spacious Disk in System Settings first.").font(.caption).foregroundStyle(.red)
            }
        }
    }

    /// The setting turns on after the user said yes to macOS, because the first check
    /// follows at once and would lose its notification.
    private func change(to isOn: Bool) {
        isRefused = false
        guard isOn else { notifies = false; return }
        Task {
            notifies = await SpaceAlert.askForPermission()
            isRefused = !notifies
        }
    }
}

import SwiftUI
import Combine

struct SidebarView: View {
    @Binding var selection: Location?
    let disks: [Location]
    let customLocations: [Location]
    let chooseFolder: () -> Void

    @State private var volume = VolumeInfo.startupDisk()

    var body: some View {
        List(selection: $selection) {
            Section("Disks") {
                Label(Location.startupDisk.title, systemImage: Location.startupDisk.symbol)
                    .tag(Location.startupDisk)
                ForEach(disks) { disk in
                    Label(disk.title, systemImage: disk.symbol).tag(disk)
                }
            }
            Section("Locations") {
                ForEach(Location.standard) { location in
                    Label(location.title, systemImage: location.symbol).tag(location)
                }
            }
            if !customLocations.isEmpty {
                Section("Folders") {
                    ForEach(customLocations) { location in
                        Label(location.title, systemImage: location.symbol).tag(location)
                            .help(location.url.path)
                    }
                }
            }
        }
        .listStyle(.sidebar)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 10) {
                Button(action: chooseFolder) {
                    Label("Scan Folder…", systemImage: "folder.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .controlSize(.large)
                .help("Choose a folder or disk to scan (⌘O)")

                if let volume { VolumeGauge(volume: volume) }
            }
            .padding(12)
        }
        .onReceive(Timer.publish(every: 30, on: .main, in: .common).autoconnect()) { _ in
            updateGauge()
        }
        .onChange(of: selection) { updateGauge() }
    }

    /// The gauge follows a selected disk. For a folder, it shows the startup disk.
    private func updateGauge() {
        let selected = selection.flatMap { VolumeInfo(at: $0.url) }
        withAnimation(.smooth) { volume = selected ?? VolumeInfo.startupDisk() }
    }
}

/// Compact capacity bar of one disk, shown at the foot of the sidebar.
struct VolumeGauge: View {
    let volume: VolumeInfo
    @State private var shown = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Image(systemName: "internaldrive").foregroundStyle(.secondary)
                Text(volume.name).font(.callout.weight(.medium)).lineLimit(1)
                Spacer()
                Text(volume.total.bytes).font(.caption).foregroundStyle(.secondary)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(.quaternary)
                    Capsule()
                        .fill(LinearGradient(colors: [Palette.accent.opacity(0.75), Palette.accent],
                                             startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * (shown ? volume.fraction : 0))
                }
            }
            .frame(height: 6)
            amount("Used", volume.used)
            amount("Available", volume.available)
        }
        .padding(12)
        .glassCard(cornerRadius: 14)
        .onAppear { withAnimation(.spring(duration: 0.9, bounce: 0.15).delay(0.2)) { shown = true } }
    }

    private func amount(_ title: String, _ bytes: Int64) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(bytes.bytes).monospacedDigit().contentTransition(.numericText())
        }
        .font(.caption)
        .foregroundStyle(.secondary)
    }
}

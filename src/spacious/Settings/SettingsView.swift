import SwiftUI

struct SettingsView: View {
    var body: some View {
        TabView {
            Tab("General", systemImage: "gearshape") { GeneralSettings() }
            Tab("Scanning", systemImage: "magnifyingglass") { ScanningSettings() }
            Tab("Exclusions", systemImage: "minus.circle") { ExclusionSettings() }
        }
        .frame(width: 500)
        .scenePadding()
    }
}

struct GeneralSettings: View {
    @AppStorage(SettingsKey.appearance) private var appearance: Appearance = .system
    @AppStorage(SettingsKey.confirmTrash) private var confirmTrash = true
    @AppStorage(SettingsKey.keepResults) private var keepResults = true
    @State private var discardError: String?
    @Namespace private var ring

    var body: some View {
        Form {
            Section {
                LabeledContent("Appearance") {
                    HStack(spacing: 18) {
                        ForEach(Appearance.allCases) { option in
                            AppearanceTile(option: option,
                                           isSelected: appearance == option,
                                           namespace: ring)
                                .onTapGesture {
                                    withAnimation(.spring(duration: 0.35, bounce: 0.3)) { appearance = option }
                                }
                        }
                    }
                }
            } footer: {
                Text("Automatic follows the appearance set in System Settings.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Section {
                Toggle("Ask before moving items to the Trash", isOn: $confirmTrash)
            }

            SpaceSettings()

            Section {
                Toggle(isOn: $keepResults) {
                    Text("Remember earlier scans")
                    Text("Keeps the names and sizes of large items in private files on this Mac, for up to \(ScanStore.historyLimit) scans of each location. If you turn this off, the saved scans move to the Trash.")
                }
                if let discardError {
                    Text("The saved scans couldn't be moved: \(discardError)")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }
            .onChange(of: keepResults) { _, isOn in
                discardError = nil
                guard !isOn else { return }
                do { try ScanStore.standard.discard() } catch { discardError = error.localizedDescription }
            }
        }
        .formStyle(.grouped)
    }
}

/// Miniature window previews, mirroring System Settings › Appearance.
struct AppearanceTile: View {
    let option: Appearance
    let isSelected: Bool
    let namespace: Namespace.ID

    var body: some View {
        VStack(spacing: 6) {
            preview
                .frame(width: 76, height: 50)
                .clipShape(.rect(cornerRadius: 7))
                .overlay {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 9)
                            .strokeBorder(Palette.accent, lineWidth: 3)
                            .padding(-4)
                            .matchedGeometryEffect(id: "ring", in: namespace)
                    }
                }
                .shadow(color: .black.opacity(0.12), radius: 2, y: 1)
            Text(option.title)
                .font(.caption)
                .foregroundStyle(isSelected ? .primary : .secondary)
        }
        .contentShape(.rect)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(option.title)
        .accessibilityAddTraits(.isButton)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private var preview: some View {
        switch option {
        case .light: MiniWindow(dark: false)
        case .dark: MiniWindow(dark: true)
        case .system:
            HStack(spacing: 0) {
                MiniWindow(dark: false).frame(width: 38, alignment: .leading).clipped()
                MiniWindow(dark: true).frame(width: 38, alignment: .trailing).clipped()
            }
        }
    }
}

private struct MiniWindow: View {
    let dark: Bool

    var body: some View {
        let bg = dark ? Color(white: 0.16) : Color(white: 0.96)
        let sidebar = dark ? Color(white: 0.22) : Color(white: 0.88)
        let bar = dark ? Color(white: 0.35) : Color(white: 0.78)
        HStack(spacing: 0) {
            sidebar.frame(width: 22)
            VStack(alignment: .leading, spacing: 4) {
                Capsule().fill(Palette.segments[0]).frame(width: 34, height: 4)
                Capsule().fill(Palette.segments[1]).frame(width: 24, height: 4)
                Capsule().fill(bar).frame(width: 30, height: 4)
            }
            .padding(6)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(bg)
        }
        .frame(width: 76, height: 50)
        .environment(\.colorScheme, dark ? .dark : .light)
    }
}

struct ScanningSettings: View {
    @AppStorage(SettingsKey.includeHidden) private var includeHidden = true
    @AppStorage(SettingsKey.packagesAsFiles) private var packagesAsFiles = true
    @AppStorage(SettingsKey.childLimit) private var childLimit = 250
    @AppStorage(SettingsKey.largestFilesLimit) private var largestFilesLimit = 200

    var body: some View {
        Form {
            Section {
                Toggle(isOn: $includeHidden) {
                    Text("Include hidden files and folders")
                    Text("~/Library and caches are hidden but often the biggest culprits.")
                }
                Toggle(isOn: $packagesAsFiles) {
                    Text("Treat apps and bundles as single items")
                    Text("Shows .app, .photoslibrary and similar as one file, like Finder.")
                }
            }
            Section {
                Picker("Items listed per folder", selection: $childLimit) {
                    ForEach([100, 250, 500, 1000], id: \.self) { Text("\($0)").tag($0) }
                }
                Picker("Largest files to keep", selection: $largestFilesLimit) {
                    ForEach([100, 200, 500, 1000], id: \.self) { Text("\($0)").tag($0) }
                }
            } header: {
                Text("Results")
            } footer: {
                Text("Changes apply to the next scan. Smaller items are grouped together to keep memory use low.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
    }
}

import SwiftUI
import AppKit

/// A card with a symbol, two lines of text, and the buttons that help.
struct NoticeCard<Actions: View>: View {
    let symbol: String
    let title: String
    let detail: String
    @ViewBuilder let actions: Actions

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(Palette.accent)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.callout.weight(.medium))
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 12)
            actions.controlSize(.small)
        }
        .padding(14)
        .glassCard(cornerRadius: 14)
    }
}

/// Asks for Full Disk Access and opens the settings page that grants it.
struct FullDiskAccessNotice: View {
    let title: String
    let detail: String
    /// Opens the list of skipped folders. The start screen has none.
    var showFolders: (() -> Void)?

    var body: some View {
        NoticeCard(symbol: "lock.shield", title: title, detail: detail) {
            if let showFolders {
                Button("Show Folders", action: showFolders)
            }
            Button("Open Settings") {
                if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
                    NSWorkspace.shared.open(url)
                }
            }
        }
    }
}

/// Says what the Trash holds. Only Finder empties it (ADR-0025).
struct TrashNotice: View {
    let model: ScanModel

    /// A small Trash matters only right after a move.
    static func isVisible(_ model: ScanModel) -> Bool {
        model.trashSize > 0
            && (model.hasMoved || (model.mode == .suggestions && model.trashSize >= Suggestions.minimumSize))
    }

    var body: some View {
        NoticeCard(symbol: "trash",
                   title: model.knowsTrash ? "The Trash holds \(model.trashSize.bytes)"
                                           : "You moved \(model.trashSize.bytes) to the Trash",
                   detail: "To make the space available, open the Trash and empty it in Finder.") {
            Button("Open Trash") { NSWorkspace.shared.open(model.trash) }
        }
    }
}

/// Says how many folders the scan couldn't read. Shows nothing for a count of 0.
struct SkippedFoldersNotice: View {
    let count: Int
    let folders: [SkippedFolder]
    /// The unidentified item of a disk scan holds the space of these folders.
    let hasUnknown: Bool
    let reveal: (URL) -> Void
    @State private var showsList = false

    var body: some View {
        if let title = Self.title(for: count) {
            FullDiskAccessNotice(
                title: title,
                detail: (hasUnknown ? "“No permission or unidentified” includes this space. " : "The totals leave them out. ")
                    + "Allow Full Disk Access, open the app again, and rescan. "
                    + "Folders that belong to the system or to another user can stay closed.",
                showFolders: folders.isEmpty ? nil : { showsList = true })
                .popover(isPresented: $showsList, arrowEdge: .bottom) {
                    SkippedFoldersList(count: count, folders: folders, reveal: reveal)
                }
        }
    }

    static func title(for count: Int) -> String? {
        switch count {
        case ..<1: nil
        case 1: "1 folder couldn't be read"
        default: "\(count.formatted()) folders couldn't be read"
        }
    }
}

/// Names the skipped folders, with the ones that Full Disk Access can open first.
struct SkippedFoldersList: View {
    let count: Int
    let folders: [SkippedFolder]
    let reveal: (URL) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            List {
                group("Closed by macOS privacy", "Full Disk Access opens most of these.",
                      folders.filter(\.isPrivacyBlock))
                group("Closed to your account", "These belong to the system or to another user.",
                      folders.filter { !$0.isPrivacyBlock })
            }
            if count > folders.count {
                Text("The list shows the first \(folders.count.formatted()) of \(count.formatted()) folders.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(10)
            }
        }
        .frame(width: 480, height: 340)
    }

    @ViewBuilder
    private func group(_ title: String, _ detail: String, _ items: [SkippedFolder]) -> some View {
        if !items.isEmpty {
            Section {
                ForEach(items) { folder in
                    Text(folder.path)
                        .font(.callout.monospaced())
                        .lineLimit(1)
                        .truncationMode(.middle)
                        .help(folder.path)
                        .contextMenu {
                            Button("Show in Finder", systemImage: "folder") {
                                reveal(URL(fileURLWithPath: folder.path))
                            }
                        }
                }
            } header: {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(title) (\(items.count.formatted()))")
                    Text(detail).font(.caption).foregroundStyle(.secondary)
                }
            }
        }
    }
}

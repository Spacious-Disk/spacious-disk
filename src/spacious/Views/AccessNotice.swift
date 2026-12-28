import SwiftUI
import AppKit

/// Asks for Full Disk Access and opens the settings page that grants it.
struct FullDiskAccessNotice: View {
    let title: String
    let detail: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "lock.shield")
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
            Button("Open Settings") {
                if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
                    NSWorkspace.shared.open(url)
                }
            }
            .controlSize(.small)
        }
        .padding(14)
        .glassCard(cornerRadius: 14)
    }
}

/// Says how many folders the scan couldn't read. Shows nothing for a count of 0.
struct SkippedFoldersNotice: View {
    let count: Int
    /// A disk scan counts the space of these folders in its Unknown item.
    let isDisk: Bool

    var body: some View {
        if let title = Self.title(for: count) {
            FullDiskAccessNotice(
                title: title,
                detail: (isDisk ? "Unknown includes this space. " : "The totals leave them out. ")
                    + "Allow Full Disk Access, open the app again, and rescan. "
                    + "Folders that belong to the system or to another user can stay closed.")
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

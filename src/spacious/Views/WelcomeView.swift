import SwiftUI
import AppKit

struct WelcomeView: View {
    let location: Location
    let scan: () -> Void
    @State private var appeared = false

    var body: some View {
        VStack(spacing: 22) {
            ZStack {
                Circle()
                    .fill(Palette.accent.opacity(0.12))
                    .frame(width: 132, height: 132)
                Image(systemName: location.symbol)
                    .font(.system(size: 52, weight: .light))
                    .foregroundStyle(Palette.accent)
                    .symbolEffect(.breathe, options: .repeating)
            }
            .scaleEffect(appeared ? 1 : 0.85)
            .opacity(appeared ? 1 : 0)

            VStack(spacing: 6) {
                Text("See what's using space in \(location.title)")
                    .font(.title2.weight(.semibold))
                Text(location.url.path)
                    .font(.callout.monospaced())
                    .foregroundStyle(.secondary)
            }
            .offset(y: appeared ? 0 : 8)
            .opacity(appeared ? 1 : 0)

            Button(action: scan) {
                Label("Scan \(location.title)", systemImage: "sparkle.magnifyingglass")
                    .padding(.horizontal, 10)
                    .padding(.vertical, 2)
            }
            .controlSize(.extraLarge)
            .prominentButton()
            .keyboardShortcut(.defaultAction)
            .opacity(appeared ? 1 : 0)

            if location == .startupDisk {
                FullDiskAccessHint()
                    .padding(.top, 8)
                    .opacity(appeared ? 1 : 0)
            }
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            withAnimation(.spring(duration: 0.6, bounce: 0.25)) { appeared = true }
        }
    }
}

struct FullDiskAccessHint: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "lock.shield")
                .font(.title3)
                .foregroundStyle(Palette.accent)
            VStack(alignment: .leading, spacing: 2) {
                Text("For a complete picture, allow Full Disk Access.")
                    .font(.callout.weight(.medium))
                Text("Without it, protected folders such as Mail and Safari data are skipped.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Button("Open Settings") {
                if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
                    NSWorkspace.shared.open(url)
                }
            }
            .controlSize(.small)
        }
        .padding(14)
        .frame(maxWidth: 520)
        .glassCard(cornerRadius: 14)
    }
}

import SwiftUI
import AppKit

struct ItemRow: View {
    let node: FileNode
    let total: Int64
    let rank: Int
    /// True while the pointer is on this row or on its chart segment.
    var isHovered = false
    /// How much the item grew or shrank since the scan on `previousDate`.
    var change: Int64?
    var previousDate: Date?
    @State private var appeared = false

    private var fraction: Double { node.fraction(of: total) }
    private var tint: Color {
        if node.isUnknown { return Palette.unknown }
        if node.isSystemVolumes { return Palette.systemVolumes }
        return node.isAggregate ? Palette.other : Palette.color(for: node.name)
    }
    private var help: String {
        if node.isUnknown {
            return "Used space that the scan can't identify. It can hold folders of other "
                + "accounts, protected system folders, snapshots, volumes that you added to "
                + "this disk, and items moved to the Trash since the scan."
        }
        if node.isSystemVolumes {
            return "Space that macOS keeps on hidden volumes, such as startup files, swap files, "
                + "updates, and Recovery. A restart can shrink the swap files."
        }
        return node.isAggregate ? "Too small to list individually" : node.url.path
    }
    private func changeHelp(_ change: Int64) -> String {
        let date = previousDate?.formatted(date: .abbreviated, time: .shortened) ?? ""
        return "\(abs(change).bytes) \(change > 0 ? "more" : "less") than in the scan on \(date)"
    }
    private var symbol: String? {
        if node.isUnknown { return "questionmark.circle" }
        if node.isSystemVolumes { return "gearshape" }
        return node.isAggregate ? "square.stack.3d.up" : nil
    }

    var body: some View {
        HStack(spacing: 12) {
            FileIcon(url: node.url, symbol: symbol)
                .frame(width: 26, height: 26)

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .firstTextBaseline) {
                    Text(node.name)
                        .lineLimit(1)
                        .truncationMode(.middle)
                        .foregroundStyle(node.isItem ? .primary : .secondary)
                    if node.canOpen {
                        Image(systemName: "chevron.right")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.tertiary)
                    }
                    Spacer(minLength: 8)
                    if let change {
                        Label(abs(change).bytes, systemImage: change > 0 ? "arrow.up" : "arrow.down")
                            .labelStyle(ChangeLabelStyle())
                            .font(.caption.weight(.medium))
                            .foregroundStyle(change > 0 ? Palette.accent : .secondary)
                            .monospacedDigit()
                            .help(changeHelp(change))
                    }
                    Text(fraction, format: .percent.precision(.fractionLength(0)))
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .monospacedDigit()
                        .fixedSize()
                    Text(node.size.bytes)
                        .monospacedDigit()
                        .fixedSize()
                        .foregroundStyle(.secondary)
                        .frame(minWidth: 72, alignment: .trailing)
                        .contentTransition(.numericText(value: Double(node.size)))
                }
                Capsule()
                    .fill(.quaternary)
                    .frame(height: 4)
                    .overlay(alignment: .leading) {
                        Capsule()
                            .fill(tint.gradient)
                            .scaleEffect(x: appeared ? max(fraction, 0.004) : 0, anchor: .leading)
                    }
            }
        }
        .padding(.vertical, 5)
        .background {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint.opacity(isHovered ? 0.16 : 0))
                .padding(.horizontal, -6)
        }
        .animation(.smooth(duration: 0.15), value: isHovered)
        .contentShape(.rect)
        .help(help)
        .onAppear {
            // Gentle stagger for the first screenful only.
            let delay = rank < 20 ? Double(rank) * 0.025 : 0
            withAnimation(.spring(duration: 0.7, bounce: 0.12).delay(delay)) { appeared = true }
        }
    }
}

/// Keeps the arrow close to the number.
private struct ChangeLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 2) {
            configuration.icon.imageScale(.small)
            configuration.title
        }
    }
}

/// Finder icon for a path, cached so long lists scroll smoothly.
struct FileIcon: View {
    let url: URL
    /// Stands in for the icon of an entry that isn't a file.
    var symbol: String?

    private static let cache = NSCache<NSString, NSImage>()

    var body: some View {
        if let symbol {
            Image(systemName: symbol)
                .font(.system(size: 16))
                .foregroundStyle(.secondary)
        } else {
            Image(nsImage: Self.icon(for: url.path))
                .resizable()
                .interpolation(.high)
        }
    }

    private static func icon(for path: String) -> NSImage {
        if let cached = cache.object(forKey: path as NSString) { return cached }
        let image = NSWorkspace.shared.icon(forFile: path)
        cache.setObject(image, forKey: path as NSString)
        return image
    }
}

import SwiftUI
import AppKit

struct ItemRow: View {
    let node: FileNode
    let total: Int64
    let rank: Int
    /// True while the pointer is on this row or on its chart segment.
    var isHovered = false
    @State private var appeared = false

    private var fraction: Double { node.fraction(of: total) }
    private var tint: Color { node.isAggregate ? Palette.other : Palette.color(for: node.name) }

    var body: some View {
        HStack(spacing: 12) {
            FileIcon(url: node.url, isAggregate: node.isAggregate)
                .frame(width: 26, height: 26)

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .firstTextBaseline) {
                    Text(node.name)
                        .lineLimit(1)
                        .truncationMode(.middle)
                        .foregroundStyle(node.isAggregate ? .secondary : .primary)
                    if node.canOpen {
                        Image(systemName: "chevron.right")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.tertiary)
                    }
                    Spacer(minLength: 8)
                    Text(fraction, format: .percent.precision(.fractionLength(0)))
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .monospacedDigit()
                    Text(node.size.bytes)
                        .monospacedDigit()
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
        .help(node.isAggregate ? "Too small to list individually" : node.url.path)
        .onAppear {
            // Gentle stagger for the first screenful only.
            let delay = rank < 20 ? Double(rank) * 0.025 : 0
            withAnimation(.spring(duration: 0.7, bounce: 0.12).delay(delay)) { appeared = true }
        }
    }
}

/// Finder icon for a path, cached so long lists scroll smoothly.
struct FileIcon: View {
    let url: URL
    var isAggregate = false

    private static let cache = NSCache<NSString, NSImage>()

    var body: some View {
        if isAggregate {
            Image(systemName: "square.stack.3d.up")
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

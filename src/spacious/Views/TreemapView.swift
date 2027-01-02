import SwiftUI

/// How the Folders view draws a folder.
enum FolderStyle: String {
    case list, treemap, details
}

/// Several levels of a folder at once. One canvas draws every area, because a view for
/// each would slow the window down (ADR-0030).
struct TreemapView: View {
    let model: ScanModel
    let folder: FileNode
    let requestTrash: ([(url: URL, size: Int64)]) -> Void

    @State private var cells: [Treemap.Cell] = []
    @State private var selected: FileNode?
    @State private var hovered: FileNode?
    @State private var preview: URL?

    /// The areas change with the window, the folder, and each removal.
    private struct Layout: Equatable {
        let size: CGSize
        let bytes: Int64
        let version: Int
    }

    var body: some View {
        VStack(spacing: 10) {
            GeometryReader { geo in
                TreemapCanvas(cells: cells)
                    .overlay { outline(hovered, width: 1.5, color: .primary.opacity(0.55)) }
                    .overlay { outline(selected, width: 3, color: Palette.accent) }
                    .contentShape(.rect)
                    .onContinuousHover { phase in
                        if case .active(let point) = phase { hovered = node(at: point) } else { hovered = nil }
                    }
                    .gesture(SpatialTapGesture(count: 2).onEnded { activate(node(at: $0.location)) })
                    .simultaneousGesture(SpatialTapGesture().onEnded { selected = node(at: $0.location) })
                    .contextMenu { menu }
                    .onChange(of: Layout(size: geo.size, bytes: folder.size, version: model.treeVersion), initial: true) { _, layout in
                        cells = Treemap.cells(of: folder, in: layout.size)
                        hovered = nil
                        if let node = selected, !cells.contains(where: { $0.node === node }) { selected = nil }
                    }
            }
            .clipShape(.rect(cornerRadius: 10))
            .overlay {
                if folder.size == 0 { ContentUnavailableView("Empty Folder", systemImage: "folder") }
            }
            .accessibilityElement()
            .accessibilityLabel("Treemap of \(folder.name). The list shows the same items.")

            caption
        }
        .padding(14)
        .glassCard()
        .focusable()
        .focusEffectDisabled()
        .onDeleteCommand(perform: trashSelection)
        .menuTrash(isOn: selected?.isItem ?? false, perform: trashSelection)
        .quickLook($preview, items: selected.map { $0.isItem ? [$0.url] : [] } ?? [])
    }

    /// The name, the size, and the place of the item under the pointer.
    private var caption: some View {
        HStack(spacing: 8) {
            if let node = hovered ?? selected {
                Text(node.name).fontWeight(.medium).lineLimit(1).truncationMode(.middle)
                Text(node.size.bytes).monospacedDigit()
                Text(node.fraction(of: folder.size), format: .percent.precision(.fractionLength(1)))
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
                Spacer(minLength: 12)
                if node.isItem {
                    Text(node.url.deletingLastPathComponent().path)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.head)
                }
            } else {
                Text("Point at an area to see its name and size. Double-click a folder to open it.")
                    .foregroundStyle(.secondary)
                Spacer()
            }
        }
        .font(.callout)
        .frame(height: 18)
    }

    @ViewBuilder private var menu: some View {
        if let node = hovered ?? selected, node.isItem {
            if node.canOpen {
                Button("Open", systemImage: "arrow.right.circle") { model.open(node) }
            }
            Button("Quick Look", systemImage: "eye") {
                selected = node
                preview = node.url
            }
            Button("Show in Finder", systemImage: "folder") { model.reveal([node.url]) }
            Divider()
            Button("Move to Trash", systemImage: "trash", role: .destructive) {
                requestTrash([(url: node.url, size: node.size)])
            }
        }
    }

    @ViewBuilder
    private func outline(_ node: FileNode?, width: CGFloat, color: Color) -> some View {
        if let node, let cell = cells.first(where: { $0.node === node }) {
            RoundedRectangle(cornerRadius: 3)
                .strokeBorder(color, lineWidth: width)
                .frame(width: cell.rect.width, height: cell.rect.height)
                .position(x: cell.rect.midX, y: cell.rect.midY)
                .allowsHitTesting(false)
        }
    }

    private func node(at point: CGPoint) -> FileNode? { Treemap.cell(at: point, in: cells)?.node }

    /// Opens a folder. For a file deep inside, it opens the folder that holds the file.
    private func activate(_ node: FileNode?) {
        guard let node else { return }
        if node.canOpen {
            model.open(node)
        } else if let parent = node.parent, parent !== folder {
            model.open(parent)
        } else if node.isItem {
            model.reveal([node.url])
        }
    }

    private func trashSelection() {
        guard let node = selected, node.isItem else { return }
        requestTrash([(url: node.url, size: node.size)])
    }
}

/// Only the areas, so the pointer doesn't draw all of them again.
private struct TreemapCanvas: View {
    let cells: [Treemap.Cell]

    var body: some View {
        Canvas { context, _ in
            for cell in cells { draw(cell, in: context) }
        }
    }

    private func draw(_ cell: Treemap.Cell, in context: GraphicsContext) {
        let shape = Path(roundedRect: cell.rect.insetBy(dx: 0.75, dy: 0.75), cornerRadius: 3)
        context.fill(shape, with: .color(tint(cell.top).opacity(cell.isOpen ? 0.2 : 0.55)))
        guard cell.rect.width > 44, cell.rect.height > 16 else { return }
        var label = context
        let inner = cell.rect.insetBy(dx: 5, dy: 2)
        label.clip(to: Path(inner))
        label.draw(Text(cell.node.name).font(.caption).fontWeight(cell.isOpen ? .semibold : .regular),
                   at: CGPoint(x: inner.minX, y: inner.minY), anchor: .topLeading)
        if !cell.isOpen, cell.rect.height > 34 {
            label.draw(Text(cell.node.size.bytes).font(.caption2).foregroundStyle(.secondary),
                       at: CGPoint(x: inner.minX, y: inner.minY + 14), anchor: .topLeading)
        }
    }

    private func tint(_ node: FileNode) -> Color {
        if node.isUnknown { return Palette.unknown }
        if node.isSystemVolumes { return Palette.systemVolumes }
        return node.isAggregate ? Palette.other : Palette.color(for: node.name)
    }
}

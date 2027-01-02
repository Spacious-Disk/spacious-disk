import SwiftUI

/// One line of the details, which makes the lines below it on demand (ADR-0034).
struct DetailsRow: Identifiable, Equatable {
    let node: FileNode
    let order: [KeyPathComparator<DetailsRow>]

    static let bySize = [KeyPathComparator(\DetailsRow.size, order: .reverse)]

    var id: FileNode.ID { node.id }
    var name: String { node.name }
    var size: Int64 { node.size }
    var items: Int { node.itemCount }
    var changed: Date { node.lastChange ?? node.modified ?? .distantPast }
    /// The share of the folder that holds the item.
    var share: Double { node.parent.map { node.fraction(of: $0.size) } ?? 1 }
    var children: [DetailsRow]? { node.canOpen ? Self.rows(of: node, order: order) : nil }

    static func == (a: DetailsRow, b: DetailsRow) -> Bool { a.node === b.node && a.order == b.order }

    /// The items of a folder in the chosen order. An entry that is no real item stays last.
    static func rows(of folder: FileNode, order: [KeyPathComparator<DetailsRow>]) -> [DetailsRow] {
        let rows = folder.children.map { DetailsRow(node: $0, order: order) }
        let ties = order + [KeyPathComparator(\DetailsRow.name, comparator: .localizedStandard)]
        return rows.filter(\.node.isItem).sorted(using: ties) + rows.filter { !$0.node.isItem }
    }
}

/// What the user picked in the details.
@MainActor @Observable
final class DetailsSelection {
    var ids = Set<FileNode.ID>()
    /// The picked items. A search through the tree finds them, so it runs once for each change.
    fileprivate(set) var nodes: [FileNode] = []
}

/// Every level of a folder in one table.
struct DetailsView: View {
    let model: ScanModel
    let folder: FileNode
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var order = DetailsRow.bySize
    @State var picks = DetailsSelection()
    @State private var preview: URL?

    var body: some View {
        let total = model.root?.size ?? folder.size
        Table(DetailsRow.rows(of: folder, order: order), children: \.children, selection: $picks.ids, sortOrder: $order) {
            TableColumn("Name", value: \.name, comparator: .localizedStandard) { row in
                HStack(spacing: 6) {
                    FileIcon(url: row.node.url, symbol: symbol(row.node)).frame(width: 16, height: 16)
                    Text(row.name).lineLimit(1).truncationMode(.middle)
                }
                .help(row.node.isItem ? row.node.url.path : row.name)
            }
            .width(min: 200, ideal: 320)
            TableColumn("Size", value: \.size) { Text($0.size.bytes).monospacedDigit() }
                .width(min: 70, ideal: 86)
            TableColumn("Share of Folder", value: \.share) { row in
                HStack(spacing: 6) {
                    Capsule()
                        .fill(.quaternary)
                        .frame(width: 50, height: 5)
                        .overlay(alignment: .leading) {
                            Capsule().fill(Palette.accent.gradient).frame(width: max(2, 50 * min(1, row.share)), height: 5)
                        }
                    Text(row.share, format: .percent.precision(.fractionLength(1))).monospacedDigit()
                }
            }
            .width(min: 110, ideal: 120)
            TableColumn("Share of Scan") { row in
                Text(row.node.fraction(of: total), format: .percent.precision(.fractionLength(1)))
                    .foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 60, ideal: 84)
            TableColumn("Items", value: \.items) { row in
                Text(row.items.formatted()).foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 50, ideal: 70)
            TableColumn("Last Change", value: \.changed) { row in
                Text(row.changed == .distantPast ? "—" : row.changed.formatted(date: .numeric, time: .omitted))
                    .foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 80, ideal: 90)
        }
        .contextMenu(forSelectionType: FileNode.ID.self) { ids in
            let picked = nodes(for: ids)
            if picked.count == 1, let node = picked.first, node.canOpen {
                Button("Open", systemImage: "arrow.right.circle") { model.open(node) }
            }
            if !picked.isEmpty {
                Button("Quick Look", systemImage: "eye") {
                    picks.ids = ids
                    preview = picked.first?.url
                }
                Button("Show in Finder", systemImage: "folder") { model.reveal(picked.map(\.url)) }
                if picked.count == 1, let node = picked.first, node.isDirectory { LeaveOutButton(node: node) }
                Divider()
                Button("Move to Trash", systemImage: "trash", role: .destructive) { trash(picked) }
            }
        } primaryAction: { ids in
            if let node = nodes(for: ids).first {
                if node.canOpen { model.open(node) } else { model.reveal([node.url]) }
            }
        }
        .onDeleteCommand { trash(picks.nodes) }
        .menuTrash(isOn: !picks.nodes.isEmpty) { trash(picks.nodes) }
        .quickLook($preview, items: picks.nodes.map(\.url))
        .onChange(of: picks.ids) { picks.nodes = nodes(for: picks.ids) }
        .onChange(of: model.treeVersion) { picks.nodes = nodes(for: picks.ids) }
        .onReceive(NotificationCenter.default.publisher(for: NSOutlineView.itemDidCollapseNotification)) { note in
            // The table forgets the selection of a hidden row, but SwiftUI keeps it. A command
            // would then act on an item that the user can't see (ADR-0040).
            guard let table = note.object as? NSOutlineView, table.numberOfSelectedRows < picks.ids.count else { return }
            picks.ids = []
            picks.nodes = []
        }
        .scrollContentBackground(.hidden)
        .clipShape(.rect(cornerRadius: 18))
        .glassCard()
    }

    private func symbol(_ node: FileNode) -> String? {
        if node.isUnknown { return "questionmark.circle" }
        if node.isSystemVolumes { return "gearshape" }
        return node.isAggregate ? "square.stack.3d.up" : nil
    }

    private func trash(_ nodes: [FileNode]) {
        requestTrash(nodes.map { (url: $0.url, size: $0.size) })
    }

    /// The selection can hold items at any level, so the search goes through the whole folder.
    private func nodes(for ids: Set<FileNode.ID>) -> [FileNode] {
        guard !ids.isEmpty else { return [] }
        var found: [FileNode] = []
        var pending = [folder]
        while let next = pending.popLast(), found.count < ids.count {
            for child in next.children where child.isItem {
                if ids.contains(child.id) { found.append(child) }
                if child.isDirectory { pending.append(child) }
            }
        }
        return found
    }
}

import SwiftUI

/// Large items that people often remove, in groups with a note on each. The view
/// selects nothing by itself.
struct SuggestionsView: View {
    let model: ScanModel
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var selection = Set<FileNode.ID>()
    @State private var preview: URL?

    var body: some View {
        VStack(spacing: 12) {
            summary
            list
        }
    }

    private var list: some View {
        List(selection: $selection) {
            ForEach(model.suggestions) { group in
                Section {
                    ForEach(group.items) { SuggestionRow(node: $0).tag($0.id) }
                } header: {
                    SuggestionHeader(group: group)
                }
            }
        }
        .contextMenu(forSelectionType: FileNode.ID.self) { ids in
            let picked = items(for: ids)
            if !picked.isEmpty {
                Button("Quick Look", systemImage: "eye") {
                    selection = ids
                    preview = picked.first?.url
                }
                Button("Show in Finder", systemImage: "folder") { model.reveal(picked.map(\.url)) }
                Divider()
                Button("Move to Trash", systemImage: "trash", role: .destructive) { trash(picked) }
            }
        } primaryAction: { ids in
            model.reveal(items(for: ids).map(\.url))
        }
        .onDeleteCommand { trash(items(for: selection)) }
        .menuTrash(isOn: !items(for: selection).isEmpty) { trash(items(for: selection)) }
        .quickLook($preview, items: items(for: selection).map(\.url))
        .listStyle(.inset)
        .scrollContentBackground(.hidden)
        .alternatingRowBackgrounds(.disabled)
        .clipShape(.rect(cornerRadius: 18))
        .glassCard()
        .overlay {
            if model.suggestions.isEmpty {
                ContentUnavailableView("No Suggestions", systemImage: "checkmark.circle",
                                       description: Text("This scan has no large caches, old downloads, or similar items."))
            }
        }
    }

    private var summary: some View {
        let selected = items(for: selection)
        let total = model.suggestions.reduce(Int64(0)) { $0 + $1.size }
        return HStack(spacing: 18) {
            Label {
                Text("Suggested items use **\(total.bytes)**. Check each one before you remove it.")
            } icon: {
                Image(systemName: "lightbulb").foregroundStyle(Palette.accent)
            }
            Spacer()
            if !selected.isEmpty {
                Text("\(selected.count) selected · \(selected.reduce(Int64(0)) { $0 + $1.size }.bytes)")
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
                Button("Move to Trash…", systemImage: "trash") { trash(selected) }
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.snappy, value: selection)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .glassCard(cornerRadius: 14)
    }

    private func items(for ids: Set<FileNode.ID>) -> [FileNode] {
        model.suggestions.flatMap(\.items).filter { ids.contains($0.id) }
    }

    private func trash(_ nodes: [FileNode]) {
        requestTrash(nodes.map { (url: $0.url, size: $0.size) })
    }
}

private struct SuggestionHeader: View {
    let group: Suggestions.Group

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Image(systemName: group.kind.symbol)
                .foregroundStyle(Palette.accent)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(group.kind.title).font(.headline).foregroundStyle(.primary)
                Text(group.kind.note)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 12)
            Text(group.size.bytes).font(.headline).monospacedDigit()
        }
        .textCase(nil)
        .padding(.vertical, 6)
    }
}

private struct SuggestionRow: View {
    let node: FileNode

    var body: some View {
        HStack(spacing: 10) {
            FileIcon(url: node.url).frame(width: 22, height: 22)
            VStack(alignment: .leading, spacing: 1) {
                Text(node.name).lineLimit(1).truncationMode(.middle)
                Text(node.url.deletingLastPathComponent().path)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.head)
            }
            Spacer(minLength: 12)
            Text(node.size.bytes).monospacedDigit().foregroundStyle(.secondary)
        }
        .padding(.vertical, 3)
        .contentShape(.rect)
        .help(node.url.path)
    }
}

extension Suggestions.Kind {
    var title: String {
        switch self {
        case .caches: "App caches"
        case .downloads: "Old downloads"
        case .xcode: "Xcode build data"
        case .backups: "iPhone and iPad backups"
        case .nodeModules: "Node.js packages"
        }
    }

    var note: String {
        switch self {
        case .caches: "Most apps build or download these files again. Quit the app first, and check that it keeps no work here."
        case .downloads: "These items arrived more than 180 days ago, and the scan found no newer change inside them."
        case .xcode: "Xcode builds this data again, so the next build takes longer."
        case .backups: "A backup can be the only copy of a device. Keep any backup that you may need."
        case .nodeModules: "Run your package manager in the project, such as npm install, to bring a folder back."
        }
    }

    var symbol: String {
        switch self {
        case .caches: "archivebox"
        case .downloads: "arrow.down.circle"
        case .xcode: "hammer"
        case .backups: "iphone"
        case .nodeModules: "shippingbox"
        }
    }
}

import SwiftUI

/// Finds items anywhere in the scan (ADR-0032).
struct SearchView: View {
    @Bindable var model: ScanModel
    let requestTrash: ([(url: URL, size: Int64)]) -> Void

    @State private var index: (version: Int, entries: ScanSearch.Index)?
    @State private var results = ScanSearch.Results()
    @State private var isInvalid = false
    @State private var selection = Set<FileNode.ID>()
    @State private var preview: URL?
    /// While the user types, ⌘⌫ belongs to the text field and not to the Trash.
    @FocusState private var isTyping: Bool

    /// A new search runs for each change of these.
    private struct Request: Equatable {
        let search: ScanSearch
        let version: Int
    }

    var body: some View {
        VStack(spacing: 12) {
            fields
            table
        }
        .task(id: Request(search: model.search, version: model.treeVersion)) { await search() }
        .onAppear { isTyping = true }
        .onChange(of: model.searchRequests) { isTyping = true }
    }

    private func search() async {
        guard model.search.isOn, let root = model.root else {
            results = ScanSearch.Results()
            isInvalid = false
            return
        }
        // Wait for a pause in the typing.
        do { try await Task.sleep(for: .milliseconds(200)) } catch { return }
        let version = model.treeVersion
        if index?.version != version { index = (version, ScanSearch.Index(of: root)) }
        guard let entries = index?.entries else { return }
        let request = model.search
        let worker = Task.detached(priority: .userInitiated) { try request.run(on: entries) }
        do {
            let found = try await withTaskCancellationHandler { try await worker.value } onCancel: { worker.cancel() }
            guard !Task.isCancelled else { return }
            results = found
            isInvalid = false
            selection.formIntersection(found.hits.map(\.id))
        } catch is ScanSearch.InvalidPattern {
            results = ScanSearch.Results()
            isInvalid = true
        } catch {}
    }

    private var fields: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                TextField(prompt, text: $model.search.text)
                    .textFieldStyle(.plain)
                    .font(.title3)
                    .focused($isTyping)
                if model.search.isOn {
                    Button("Clear Search", systemImage: "xmark.circle.fill") { model.search = ScanSearch() }
                        .labelStyle(.iconOnly)
                        .buttonStyle(.plain)
                        .foregroundStyle(.secondary)
                        .help("Clear the search")
                }
            }
            HStack(spacing: 8) {
                Picker("Match", selection: $model.search.pattern) {
                    ForEach(ScanSearch.Pattern.allCases) { Text($0.rawValue).tag($0) }
                }
                Picker("Items", selection: $model.search.items) {
                    ForEach(ScanSearch.Items.allCases) { Text($0.rawValue).tag($0) }
                }
                Picker("Size", selection: $model.search.size) {
                    ForEach(ScanSearch.Size.allCases) { Text($0.title).tag($0) }
                }
                Picker("Kind", selection: $model.search.kind) {
                    ForEach(FileFilter.Kind.allCases) { Text($0.rawValue).tag($0) }
                }
                Picker("Age", selection: $model.search.age) {
                    ForEach(FileFilter.Age.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            .labelsHidden()
            .controlSize(.small)
            status
        }
        .padding(14)
        .glassCard(cornerRadius: 14)
    }

    private var prompt: String {
        switch model.search.pattern {
        case .text: "Name, or a part of it"
        case .wildcard: "*.mov; backup-??.zip"
        case .regex: "Regular expression"
        }
    }

    private var status: some View {
        HStack {
            if isInvalid {
                Label("This regular expression isn't valid.", systemImage: "exclamationmark.triangle")
                    .foregroundStyle(.orange)
            } else if model.search.isOn {
                Text(results.count > results.hits.count
                     ? "\(results.count.formatted()) items found. The list shows the \(results.hits.count.formatted()) largest."
                     : "\(results.count.formatted()) items found.")
                if let folded = index?.entries.folded, folded > 0 {
                    Text("The scan grouped \(folded.formatted()) small items, and a search can't find those.")
                }
            } else {
                Text("The search covers every folder of this scan.")
            }
            Spacer()
            let selected = nodes(for: selection)
            if !selected.isEmpty {
                Button("Move to Trash…", systemImage: "trash", action: trashSelection).controlSize(.small)
            }
        }
        .font(.caption)
        .foregroundStyle(.secondary)
        .frame(height: 18)
    }

    private var table: some View {
        Table(results.hits, selection: $selection) {
            TableColumn("Name") { node in
                HStack(spacing: 8) {
                    FileIcon(url: node.url).frame(width: 18, height: 18)
                    Text(node.name).lineLimit(1).truncationMode(.middle)
                }
            }
            .width(min: 180, ideal: 300)
            TableColumn("Size") { Text($0.size.bytes).monospacedDigit() }
                .width(min: 70, ideal: 90)
            TableColumn("Items") { node in
                Text(node.isDirectory ? node.itemCount.formatted() : "")
                    .foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 50, ideal: 70)
            TableColumn("Modified") { node in
                Text((node.lastChange ?? node.modified)?.formatted(date: .numeric, time: .omitted) ?? "—")
                    .foregroundStyle(.secondary)
            }
            .width(min: 80, ideal: 90)
            TableColumn("Location") { node in
                Text(node.url.deletingLastPathComponent().path)
                    .foregroundStyle(.secondary).lineLimit(1).truncationMode(.head)
            }
        }
        .contextMenu(forSelectionType: FileNode.ID.self) { ids in
            let picked = nodes(for: ids)
            if picked.count == 1, let node = picked.first {
                Button("Show in Folders", systemImage: "list.bullet.indent") { model.showInFolders(node) }
            }
            if !picked.isEmpty {
                Button("Quick Look", systemImage: "eye") {
                    selection = ids
                    preview = picked.first?.url
                }
                Button("Show in Finder", systemImage: "folder") { model.reveal(picked.map(\.url)) }
                Divider()
                Button("Move to Trash", systemImage: "trash", role: .destructive) {
                    requestTrash(picked.map { (url: $0.url, size: $0.size) })
                }
            }
        } primaryAction: { ids in
            if let node = nodes(for: ids).first { model.showInFolders(node) }
        }
        .onDeleteCommand(perform: trashSelection)
        .menuTrash(isOn: !isTyping && !nodes(for: selection).isEmpty, perform: trashSelection)
        .quickLook($preview, items: nodes(for: selection).map(\.url))
        .scrollContentBackground(.hidden)
        .overlay {
            if results.hits.isEmpty {
                if model.search.isOn, !isInvalid {
                    ContentUnavailableView("No Items Found", systemImage: "magnifyingglass")
                } else if !model.search.isOn {
                    ContentUnavailableView("Search This Scan", systemImage: "magnifyingglass",
                                           description: Text("Type a name, or pick a size, a kind, or an age."))
                }
            }
        }
        .clipShape(.rect(cornerRadius: 18))
        .glassCard()
    }

    private func trashSelection() {
        requestTrash(nodes(for: selection).map { (url: $0.url, size: $0.size) })
    }

    private func nodes(for ids: Set<FileNode.ID>) -> [FileNode] {
        results.hits.filter { ids.contains($0.id) }
    }
}

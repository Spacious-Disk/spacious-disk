import SwiftUI

/// Files with the same content, and a safe way to remove the extra copies (ADR-0033).
struct DuplicatesView: View {
    let model: ScanModel
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var preview: URL?

    private var search: DuplicateSearch { model.duplicates }

    var body: some View {
        switch search.phase {
        case .idle: start
        case .running: running
        case .finished: results
        }
    }

    private var start: some View {
        @Bindable var search = search
        return VStack(spacing: 16) {
            Image(systemName: "doc.on.doc").font(.system(size: 40, weight: .light)).foregroundStyle(Palette.accent)
            Text("Find files with the same content").font(.title3.weight(.semibold))
            Text("The app reads the files that share a size, so a large folder takes a few minutes. It removes nothing by itself.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 420)
            Form {
                Picker("Smallest file", selection: $search.scope.minimumSize) {
                    ForEach([100_000, 1_000_000, 10_000_000, 100_000_000] as [Int64], id: \.self) { Text($0.bytes).tag($0) }
                }
                .fixedSize()
                Toggle(isOn: $search.scope.everywhere) {
                    Text("Include the Library, hidden folders, and system folders")
                    Text("Apps often need each copy there.")
                }
            }
            .frame(maxWidth: 420)
            Button("Find Duplicates", systemImage: "magnifyingglass") {
                if let root = model.root { search.start(in: root) }
            }
            .controlSize(.large)
            .prominentButton()
            .disabled(model.root == nil)
        }
        .padding(28)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .glassCard()
    }

    private var running: some View {
        VStack(spacing: 14) {
            if let share = search.share {
                ProgressView(value: share).frame(width: 280)
                Text("Comparing the content: \(share, format: .percent.precision(.fractionLength(0)))").monospacedDigit()
            } else {
                ProgressView().controlSize(.large)
                Text("Looking for files of the same size…")
            }
            Button("Stop") { search.cancel() }.keyboardShortcut(.cancelAction)
        }
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .glassCard()
    }

    private var results: some View {
        VStack(spacing: 12) {
            summary
            List {
                ForEach(search.groups) { group in
                    Section {
                        ForEach(group.copies) { copy in row(copy, in: group) }
                    } header: {
                        header(group)
                    }
                }
            }
            .listStyle(.inset)
            .scrollContentBackground(.hidden)
            .overlay {
                if search.groups.isEmpty {
                    ContentUnavailableView("No Duplicates Found", systemImage: "checkmark.circle",
                                           description: Text("No two files from \(search.scope.minimumSize.bytes) have the same content."))
                }
            }
            .clipShape(.rect(cornerRadius: 18))
            .glassCard()
        }
        .quickLookPreview($preview)
        .menuTrash(isOn: !search.selection.isEmpty, perform: trashSelection)
    }

    private var summary: some View {
        let gain = search.groups.reduce(Int64(0)) { $0 + $1.gain }
        return HStack(spacing: 12) {
            Text("**\(search.groups.count.formatted())** groups. You can free about **\(gain.bytes)**.")
            Button("Search Again", systemImage: "arrow.counterclockwise") { search.reset() }
                .labelStyle(.iconOnly)
                .help("Change the options and search again")
            Spacer()
            if !search.selection.isEmpty {
                Text("\(search.selection.count.formatted()) selected · \(search.selectedBytes.bytes)")
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            Menu("Select Copies") {
                Button("All but the Newest") { search.selectExtras(keep: .newest) }
                Button("All but the Oldest") { search.selectExtras(keep: .oldest) }
                Divider()
                Button("None") { search.clearSelection() }
            }
            .fixedSize()
            .disabled(search.groups.isEmpty)
            Button("Move to Trash…", systemImage: "trash", action: trashSelection)
                .disabled(search.selection.isEmpty)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .glassCard(cornerRadius: 14)
    }

    private func header(_ group: Duplicates.Group) -> some View {
        HStack(spacing: 8) {
            FileIcon(url: group.copies[0].url).frame(width: 18, height: 18)
            Text(group.copies[0].url.lastPathComponent).fontWeight(.semibold).lineLimit(1).truncationMode(.middle)
            Text("\(group.copies.count) copies of \(group.size.bytes)").foregroundStyle(.secondary)
            Spacer()
            Text(group.gain > 0 ? "Frees \(group.gain.bytes)" : "These copies share their space")
                .foregroundStyle(.secondary)
                .monospacedDigit()
        }
        .font(.callout)
    }

    private func row(_ copy: Duplicates.Copy, in group: Duplicates.Group) -> some View {
        HStack(spacing: 10) {
            Toggle(copy.url.lastPathComponent, isOn: Binding(
                get: { search.selection.contains(copy.id) },
                set: { _ in search.toggle(copy, in: group) }))
                .toggleStyle(.checkbox)
                .labelsHidden()
                .disabled(!search.canSelect(copy, in: group))
                .help(search.canSelect(copy, in: group) ? "Select this copy" : "One copy always stays")
            Text(copy.url.path).lineLimit(1).truncationMode(.middle)
            Spacer(minLength: 12)
            if copy.ownBytes == 0 {
                Text("Shares its space")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .help("A copy from Finder shares its space with the original. Its removal frees nothing while the original stays.")
            }
            Text(copy.modified.formatted(date: .numeric, time: .omitted)).foregroundStyle(.secondary).monospacedDigit()
        }
        .contentShape(.rect)
        .contextMenu {
            Button("Quick Look", systemImage: "eye") { preview = copy.url }
            Button("Show in Finder", systemImage: "folder") { model.reveal([copy.url]) }
        }
    }

    private func trashSelection() {
        requestTrash(search.groups.flatMap { group in
            group.copies.filter { search.selection.contains($0.id) }.map { (url: $0.url, size: group.size) }
        })
    }
}

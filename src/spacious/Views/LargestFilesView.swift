import SwiftUI

/// Flat ranking of the biggest individual files (and packages) found anywhere
/// in the scan — usually the quickest wins for freeing space.
struct LargestFilesView: View {
    let model: ScanModel
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var selection = Set<LargeFile.ID>()
    @State private var preview: URL?

    private var maxSize: Int64 { model.largestFiles.first?.size ?? 1 }

    var body: some View {
        VStack(spacing: 12) {
            summary

            Table(model.largestFiles, selection: $selection) {
                TableColumn("Name") { file in
                    HStack(spacing: 8) {
                        FileIcon(url: file.url).frame(width: 18, height: 18)
                        Text(file.name).lineLimit(1).truncationMode(.middle)
                    }
                }
                .width(min: 200, ideal: 320)

                TableColumn("Size") { file in
                    HStack(spacing: 8) {
                        Capsule()
                            .fill(Palette.color(for: file.url.pathExtension).gradient)
                            .frame(width: max(3, 60 * Double(file.size) / Double(maxSize)), height: 5)
                            .frame(width: 60, alignment: .leading)
                        Text(file.size.bytes).monospacedDigit()
                    }
                }
                .width(min: 130, ideal: 150)

                TableColumn("Modified") { file in
                    Text(file.modified.map { $0.formatted(date: .numeric, time: .omitted) } ?? "—")
                        .foregroundStyle(.secondary)
                }
                .width(min: 80, ideal: 100)

                TableColumn("Location") { file in
                    Text(file.location)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.head)
                }
            }
            .contextMenu(forSelectionType: LargeFile.ID.self) { ids in
                let picked = files(for: ids)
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
                model.reveal(files(for: ids).map(\.url))
            }
            .onDeleteCommand(perform: trashSelection)
            .menuTrash(isOn: !files(for: selection).isEmpty, perform: trashSelection)
            .quickLook($preview, items: files(for: selection).map(\.url))
            .scrollContentBackground(.hidden)
            .clipShape(.rect(cornerRadius: 18))
            .glassCard()
        }
    }

    private var summary: some View {
        let selected = files(for: selection)
        let selectedBytes = selected.reduce(Int64(0)) { $0 + $1.size }
        let topTen = model.largestFiles.prefix(10).reduce(Int64(0)) { $0 + $1.size }
        return HStack(spacing: 18) {
            Label {
                Text("Top 10 files use **\(topTen.bytes)**")
            } icon: {
                Image(systemName: "chart.bar.xaxis").foregroundStyle(Palette.accent)
            }
            Spacer()
            if !selected.isEmpty {
                Text("\(selected.count) selected · \(selectedBytes.bytes)")
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
                Button("Move to Trash…", systemImage: "trash") {
                    requestTrash(selected.map { (url: $0.url, size: $0.size) })
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.snappy, value: selection)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .glassCard(cornerRadius: 14)
    }

    private func trashSelection() {
        requestTrash(files(for: selection).map { (url: $0.url, size: $0.size) })
    }

    private func files(for ids: Set<LargeFile.ID>) -> [LargeFile] {
        model.largestFiles.filter { ids.contains($0.id) }
    }
}

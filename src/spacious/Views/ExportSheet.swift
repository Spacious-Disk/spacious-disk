import AppKit
import SwiftUI
import UniformTypeIdentifiers

/// Asks what a report holds, and then where to save it (ADR-0035).
struct ExportSheet: View {
    let model: ScanModel
    @Environment(\.dismiss) private var dismiss
    @State private var format = Report.Format.pdf
    @State private var levels = 3
    @State private var minimumSize: Int64 = 1_000_000
    @State private var failure: String?
    @State private var isWriting = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Export a Report").font(.title3.weight(.semibold))
            Text("The report covers “\((model.reportFolder ?? model.root)?.name ?? "")”.").foregroundStyle(.secondary)
            Form {
                Picker("Format", selection: $format) {
                    ForEach(Report.Format.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                Picker("Levels", selection: $levels) {
                    ForEach([1, 2, 3, 5], id: \.self) { Text("\($0)").tag($0) }
                    Text("All").tag(Int.max)
                }
                Picker("Smallest item", selection: $minimumSize) {
                    Text("Any size").tag(Int64(0))
                    ForEach([1_000_000, 10_000_000, 100_000_000, 1_000_000_000] as [Int64], id: \.self) { Text($0.bytes).tag($0) }
                }
            }
            if let failure { Text(failure).font(.caption).foregroundStyle(.red) }
            HStack {
                if isWriting { ProgressView().controlSize(.small) }
                Spacer()
                Button("Cancel", role: .cancel) { dismiss() }.keyboardShortcut(.cancelAction)
                Button("Export…", action: save).keyboardShortcut(.defaultAction).disabled(isWriting)
            }
        }
        .padding(20)
        .frame(width: 380)
    }

    private func save() {
        guard let report = model.report(levels: levels == .max ? nil : levels, minimumSize: minimumSize) else { return }
        let panel = NSSavePanel()
        panel.allowedContentTypes = [UTType(filenameExtension: format.fileExtension) ?? .data]
        panel.nameFieldStringValue = "\(report.title) report.\(format.fileExtension)"
        guard panel.runModal() == .OK, let url = panel.url else { return }
        isWriting = true
        failure = nil
        Task {
            defer { isWriting = false }
            do {
                try await report.data(as: format).write(to: url, options: .atomic)
                dismiss()
                model.reveal([url])
            } catch {
                failure = error.localizedDescription
            }
        }
    }
}

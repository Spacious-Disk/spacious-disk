import SwiftUI

/// The files of the scan by kind, age, and extension (ADR-0031).
struct StatisticsView: View {
    let model: ScanModel
    @State private var selection: ScanStatistics.Extension.ID?

    var body: some View {
        if let statistics = model.statistics, statistics.total.count > 0 {
            VStack(spacing: 14) {
                header(statistics)
                // In a short window, these cards scroll and leave room for the table.
                ViewThatFits(in: .vertical) {
                    cards(statistics)
                    ScrollView { cards(statistics) }
                }
                .frame(maxHeight: 262)
                extensions(statistics).frame(minHeight: 120)
            }
        } else {
            ContentUnavailableView("No Statistics", systemImage: "chart.bar.xaxis",
                                   description: Text("The scan found no files."))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func cards(_ statistics: ScanStatistics) -> some View {
        HStack(alignment: .top, spacing: 14) {
            KindList(statistics: statistics) { model.showFiles(FileFilter(kind: $0)) }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .glassCard()
            AgeList(statistics: statistics)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .glassCard()
        }
        .frame(height: 262)
    }

    private func header(_ statistics: ScanStatistics) -> some View {
        HStack {
            Text("**\(statistics.total.count.formatted())** files use **\(statistics.total.bytes.bytes)**")
            Spacer()
            Text(note(statistics))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .glassCard(cornerRadius: 14)
    }

    private func note(_ statistics: ScanStatistics) -> String {
        let date = model.scannedAt?.formatted(date: .abbreviated, time: .shortened) ?? ""
        return statistics.isPartial ? "Small files are missing. Rescan this location to count them."
                                    : "As of the scan on \(date)"
    }

    private func extensions(_ statistics: ScanStatistics) -> some View {
        let total = max(1, statistics.total.bytes)
        let largest = max(1, statistics.extensions.first?.bytes ?? 1)
        return Table(statistics.extensions, selection: $selection) {
            TableColumn("Extension") { Text($0.title) }
                .width(min: 110, ideal: 150)
            TableColumn("Kind") { Text($0.kind.title).foregroundStyle(.secondary) }
                .width(min: 110, ideal: 170)
            TableColumn("Size") { item in
                HStack(spacing: 8) {
                    Capsule()
                        .fill(Palette.color(for: item.name).gradient)
                        .frame(width: max(3, 80 * Double(item.bytes) / Double(largest)), height: 5)
                        .frame(width: 80, alignment: .leading)
                    Text(item.bytes.bytes).monospacedDigit()
                }
            }
            .width(min: 160, ideal: 190)
            TableColumn("Share") { item in
                Text(Double(item.bytes) / Double(total), format: .percent.precision(.fractionLength(1)))
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            .width(min: 50, ideal: 60)
            TableColumn("Files") { Text($0.count.formatted()).foregroundStyle(.secondary).monospacedDigit() }
        }
        .contextMenu(forSelectionType: ScanStatistics.Extension.ID.self) { ids in
            if let name = ids.first, !name.isEmpty {
                Button("Show Largest Files", systemImage: "list.number") { showFiles(name) }
            }
        } primaryAction: { ids in
            if let name = ids.first { showFiles(name) }
        }
        .scrollContentBackground(.hidden)
        .clipShape(.rect(cornerRadius: 18))
        .glassCard()
    }

    private func showFiles(_ name: String) {
        guard !name.isEmpty else { return }
        model.showFiles(FileFilter(fileExtension: name))
    }
}

/// A bar for each kind. A click lists the largest files of the kind.
private struct KindList: View {
    let statistics: ScanStatistics
    let show: (FileFilter.Kind) -> Void

    var body: some View {
        let kinds = statistics.kinds
        let largest = kinds.first?.tally.bytes ?? 1
        VStack(alignment: .leading, spacing: 8) {
            Text("Kinds").font(.headline)
            ForEach(kinds, id: \.kind) { kind, tally in
                Button { show(kind) } label: {
                    TallyRow(title: kind.title, tally: tally, largest: largest, color: color(of: kind))
                }
                .buttonStyle(.plain)
                .help("\(tally.count.formatted()) files. Click to list the largest.")
            }
        }
        .padding(16)
    }

    private func color(of kind: FileFilter.Kind) -> Color {
        kind == .other ? Palette.other : Palette.color(at: FileFilter.Kind.allCases.firstIndex(of: kind) ?? 0)
    }
}

private struct AgeList: View {
    let statistics: ScanStatistics

    var body: some View {
        let ages = statistics.ages.filter { $0.group != .unknown || $0.tally.count > 0 }
        let largest = ages.map(\.tally.bytes).max() ?? 1
        VStack(alignment: .leading, spacing: 8) {
            Text("Time since the last change").font(.headline)
            ForEach(ages, id: \.group) { group, tally in
                TallyRow(title: group.title, tally: tally, largest: largest, color: Palette.accent)
                    .help("\(tally.count.formatted()) files")
            }
        }
        .padding(16)
    }
}

private struct TallyRow: View {
    let title: String
    let tally: Tally
    let largest: Int64
    let color: Color

    var body: some View {
        HStack(spacing: 10) {
            Text(title).lineLimit(1).frame(width: 104, alignment: .leading)
            GeometryReader { geo in
                Capsule()
                    .fill(color.gradient)
                    .frame(width: tally.bytes > 0 ? max(3, geo.size.width * Double(tally.bytes) / Double(max(1, largest))) : 0,
                           height: 6)
                    .frame(maxHeight: .infinity)
            }
            Text(tally.bytes.bytes).monospacedDigit().foregroundStyle(.secondary)
                .frame(width: 76, alignment: .trailing)
        }
        .frame(height: 18)
        .contentShape(.rect)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue("\(tally.bytes.bytes) in \(tally.count.formatted()) files")
    }
}

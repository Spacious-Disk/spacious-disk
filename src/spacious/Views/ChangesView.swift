import Charts
import SwiftUI

/// Compares the current results with an earlier scan (ADR-0036).
struct ChangesView: View {
    let model: ScanModel
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var changes: [ScanChange]?
    @State private var order = [KeyPathComparator(\ScanChange.magnitude, order: .reverse)]
    @State private var selection = Set<ScanChange.ID>()

    /// The comparison runs again for each change of these.
    private struct Request: Equatable {
        let date: Date?
        let version: Int
    }

    var body: some View {
        Group {
            if let previous = model.previous {
                // In a short window, the rows matter more than the chart.
                ViewThatFits(in: .vertical) {
                    content(previous.date, hasChart: true)
                    content(previous.date, hasChart: false)
                }
            } else {
                ContentUnavailableView {
                    Label("No Earlier Scan", systemImage: "clock.arrow.circlepath")
                } description: {
                    Text(reason)
                }
            }
        }
        .task(id: Request(date: model.previous?.date, version: model.treeVersion)) {
            guard model.previous != nil else { return }
            let found = await model.findChanges()
            guard !Task.isCancelled else { return }
            changes = found
            selection.formIntersection(found.map(\.id))
        }
    }

    private var reason: String {
        if let source = model.source { return "These results come from the scan of \(source.title). Open \(source.title) to compare its scans." }
        return "Scan this location again later. The app then shows what grew and what shrank."
    }

    private func content(_ date: Date, hasChart: Bool) -> some View {
        VStack(spacing: 12) {
            header(date, hasChart: hasChart)
            table.frame(minHeight: hasChart ? 180 : 0, idealHeight: 180, maxHeight: .infinity)
        }
    }

    // MARK: Header

    private func header(_ date: Date, hasChart: Bool) -> some View {
        let total = (model.root?.foundSize ?? 0) - (model.previous?.root.node(at: model.root?.url.path ?? "")?.foundSize ?? 0)
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Text(total == 0 ? "No change in size" : "\(Self.signed(total)) in total").font(.headline)
                Spacer()
                if model.earlierScans.count > 1 || model.earlierScans.first.map({ $0.date != date }) == true {
                    Picker("Compare with", selection: Binding(
                        get: { model.earlierScans.first { $0.date == date } },
                        set: { entry in if let entry { Task { await model.compare(with: entry) } } })) {
                        ForEach(model.earlierScans.reversed()) { Text(Self.text($0.date)).tag(Optional($0)) }
                    }
                    .fixedSize()
                } else {
                    Text("Since \(Self.text(date))").foregroundStyle(.secondary)
                }
            }
            if hasChart, points.count > 1 { chart(date) }
        }
        .padding(14)
        .glassCard(cornerRadius: 14)
    }

    private var points: [(date: Date, size: Int64)] {
        var points = model.earlierScans.map { (date: $0.date, size: $0.size) }
        if let root = model.root, let date = model.scannedAt { points.append((date, root.foundSize)) }
        return points
    }

    private func chart(_ picked: Date) -> some View {
        let points = points
        let low = points.map(\.size).min() ?? 0, high = points.map(\.size).max() ?? 1
        let room = max(1, (high - low) / 5)
        return Chart(points, id: \.date) { point in
            LineMark(x: .value("Date", point.date), y: .value("Size", point.size))
                .foregroundStyle(Palette.accent)
                .interpolationMethod(.monotone)
            PointMark(x: .value("Date", point.date), y: .value("Size", point.size))
                .foregroundStyle(Palette.accent)
                .symbolSize(point.date == picked ? 90 : 30)
                .accessibilityLabel(Self.text(point.date))
                .accessibilityValue(point.size.bytes)
        }
        .chartYScale(domain: max(0, low - room)...(high + room))
        .chartYAxis {
            AxisMarks(values: .automatic(desiredCount: 3)) { value in
                AxisGridLine()
                AxisValueLabel { if let size = value.as(Int64.self) { Text(size.bytes) } }
            }
        }
        .frame(height: 96)
    }

    // MARK: Table

    private var table: some View {
        Table((changes ?? []).sorted(using: order), selection: $selection, sortOrder: $order) {
            TableColumn("Name", value: \.name, comparator: .localizedStandard) { change in
                HStack(spacing: 8) {
                    FileIcon(url: URL(fileURLWithPath: change.path, isDirectory: change.isDirectory),
                             symbol: change.kind == .smaller ? "square.stack.3d.up" : nil)
                        .frame(width: 18, height: 18)
                    Text(change.kind == .smaller ? "Small items in \(change.name)" : change.name)
                        .lineLimit(1).truncationMode(.middle)
                }
                .help(change.path)
            }
            .width(min: 160, ideal: 260)
            TableColumn("Change", value: \.magnitude) { change in
                Text(Self.signed(change.change)).monospacedDigit()
                    .foregroundStyle(change.change > 0 ? Palette.accent : .secondary)
            }
            .width(min: 84, ideal: 96)
            TableColumn("Kind", value: \.kind.rawValue) { Text($0.kind.rawValue).foregroundStyle(.secondary) }
                .width(min: 60, ideal: 80)
            TableColumn("Before", value: \.before) { change in
                Text(change.kind == .added || change.kind == .smaller ? "" : change.before.bytes)
                    .foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 64, ideal: 78)
            TableColumn("Now", value: \.after) { change in
                Text(change.kind == .removed || change.kind == .smaller ? "" : change.after.bytes)
                    .foregroundStyle(.secondary).monospacedDigit()
            }
            .width(min: 64, ideal: 78)
            TableColumn("Location") { change in
                Text((change.path as NSString).deletingLastPathComponent)
                    .foregroundStyle(.secondary).lineLimit(1).truncationMode(.head)
            }
        }
        .contextMenu(forSelectionType: ScanChange.ID.self) { ids in
            let picked = nodes(for: ids)
            if picked.count == 1, let node = picked.first {
                Button("Show in Folders", systemImage: "list.bullet.indent") { model.showInFolders(node) }
            }
            if !picked.isEmpty {
                Button("Show in Finder", systemImage: "folder") { model.reveal(picked.map(\.url)) }
                Divider()
                Button("Move to Trash", systemImage: "trash", role: .destructive) { trash(picked) }
            }
        } primaryAction: { ids in
            if let node = nodes(for: ids).first { model.showInFolders(node) }
        }
        .onDeleteCommand { trash(nodes(for: selection)) }
        .menuTrash(isOn: !nodes(for: selection).isEmpty) { trash(nodes(for: selection)) }
        .scrollContentBackground(.hidden)
        .overlay {
            if changes == nil {
                ProgressView()
            } else if changes?.isEmpty == true {
                ContentUnavailableView("No Big Changes", systemImage: "equal.circle",
                                       description: Text("Nothing changed by \(ScanModel.minimumChange.bytes) or more."))
            }
        }
        .clipShape(.rect(cornerRadius: 18))
        .glassCard()
    }

    private func trash(_ nodes: [FileNode]) { requestTrash(nodes.map { (url: $0.url, size: $0.size) }) }

    /// An item that is gone, and a sum of small items, have nothing to act on.
    private func nodes(for ids: Set<ScanChange.ID>) -> [FileNode] {
        (changes ?? []).filter { ids.contains($0.id) && $0.kind != .removed && $0.kind != .smaller }
            .compactMap { model.root?.node(at: $0.path) }.filter(\.isItem)
    }

    private static func signed(_ bytes: Int64) -> String { (bytes > 0 ? "+" : "−") + abs(bytes).bytes }
    private static func text(_ date: Date) -> String { date.formatted(date: .abbreviated, time: .shortened) }
}

private extension ScanChange {
    var magnitude: Int64 { abs(change) }
}

import SwiftUI
import Charts

/// Donut of the current folder's biggest children (top 8 + "Other").
/// Click a segment to select it; click again (or double-click a row) to open.
struct UsageChart: View {
    let folder: FileNode
    let highlighted: FileNode?
    let activate: (FileNode) -> Void

    @State private var selectedValue: Double?
    @State private var revealed = false

    private struct Slice: Identifiable, Equatable {
        let id: String
        let name: String
        let size: Int64
        let color: Color
        let node: FileNode?
    }

    private var slices: [Slice] {
        let visible = folder.children.filter { !$0.isAggregate && $0.size > 0 }.prefix(8)
        var result = visible.map {
            Slice(id: $0.url.path, name: $0.name, size: $0.size,
                  color: Palette.color(for: $0.name), node: $0)
        }
        let rest = folder.size - visible.reduce(Int64(0)) { $0 + $1.size }
        if rest > 0 {
            result.append(Slice(id: "other", name: "Everything else", size: rest,
                                color: Palette.other, node: nil))
        }
        return result
    }

    private var selectedSlice: Slice? {
        if let highlighted, let match = slices.first(where: { $0.node?.id == highlighted.id }) {
            return match
        }
        guard let selectedValue else { return nil }
        var running = 0.0
        for slice in slices {
            running += Double(slice.size)
            if selectedValue <= running { return slice }
        }
        return nil
    }

    var body: some View {
        VStack(spacing: 16) {
            Chart(slices) { slice in
                SectorMark(angle: .value("Size", revealed ? Double(slice.size) : 0.0001),
                           innerRadius: .ratio(0.64),
                           outerRadius: .ratio(selectedSlice?.id == slice.id ? 1.0 : 0.94),
                           angularInset: 1.5)
                    .cornerRadius(5)
                    .foregroundStyle(slice.color)
                    .opacity(selectedSlice == nil || selectedSlice?.id == slice.id ? 1 : 0.4)
            }
            .chartLegend(.hidden)
            .chartAngleSelection(value: $selectedValue)
            .chartBackground { proxy in
                GeometryReader { geo in
                    if let plot = proxy.plotFrame {
                        let frame = geo[plot]
                        centreLabel
                            .frame(width: frame.width * 0.56)
                            .position(x: frame.midX, y: frame.midY)
                    }
                }
            }
            .frame(height: 250)
            .animation(.smooth(duration: 0.35), value: selectedSlice?.id)
            .onTapGesture(count: 2) {
                if let node = selectedSlice?.node { activate(node) }
            }

            legend
        }
        .onAppear {
            withAnimation(.spring(duration: 0.9, bounce: 0.1)) { revealed = true }
        }
    }

    @ViewBuilder
    private var centreLabel: some View {
        let slice = selectedSlice
        VStack(spacing: 2) {
            Text(slice?.name ?? folder.name)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .truncationMode(.middle)
            Text((slice?.size ?? folder.size).bytes)
                .font(.system(.title2, design: .rounded).weight(.semibold))
                .monospacedDigit()
                .contentTransition(.numericText())
            if let slice {
                Text(Double(slice.size) / Double(max(folder.size, 1)),
                     format: .percent.precision(.fractionLength(0...1)))
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .multilineTextAlignment(.center)
    }

    private var legend: some View {
        VStack(alignment: .leading, spacing: 7) {
            ForEach(slices) { slice in
                Button {
                    if let node = slice.node { activate(node) }
                } label: {
                    HStack(spacing: 8) {
                        Circle().fill(slice.color).frame(width: 8, height: 8)
                        Text(slice.name).lineLimit(1).truncationMode(.middle)
                        Spacer()
                        Text(slice.size.bytes)
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    .font(.callout)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .opacity(selectedSlice == nil || selectedSlice?.id == slice.id ? 1 : 0.55)
            }
        }
    }
}

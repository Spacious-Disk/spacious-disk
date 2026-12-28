import SwiftUI
import Charts

/// Ring chart of the current folder's biggest children (top 8 + "Everything else").
/// Point at a segment to see its row, click to select it, double-click to open it.
struct UsageChart: View {
    let folder: FileNode
    /// The segment of the selected row.
    let selected: String?
    /// The segment under the pointer, shared with the list.
    @Binding var hovered: String?
    let select: (FileNode) -> Void
    let activate: (FileNode) -> Void

    @State private var revealed = false

    var body: some View {
        let slices = ChartSlices(folder: folder)
        let active = slices.active(hovered: hovered, selected: selected)
        VStack(spacing: 16) {
            Chart(slices.all) { slice in
                SectorMark(angle: .value("Size", revealed ? Double(slice.size) : 0.0001),
                           innerRadius: .ratio(ChartSlices.innerRatio),
                           outerRadius: .ratio(active?.id == slice.id ? 1.0 : 0.94),
                           angularInset: 1.5)
                    .cornerRadius(5)
                    .foregroundStyle(slice.color)
                    .opacity(active == nil || active?.id == slice.id ? 1 : 0.4)
            }
            .chartLegend(.hidden)
            .chartOverlay { proxy in
                GeometryReader { geo in
                    if let plot = proxy.plotFrame {
                        let frame = geo[plot]
                        centreLabel(for: active)
                            .frame(width: frame.width * 0.56)
                            .position(x: frame.midX, y: frame.midY)
                            .allowsHitTesting(false)
                        pointerArea(slices: slices, frame: frame)
                    }
                }
            }
            .frame(height: 250)
            .animation(.smooth(duration: 0.35), value: active?.id)

            legend(slices: slices, active: active)
        }
        .onAppear {
            withAnimation(.spring(duration: 0.9, bounce: 0.1)) { revealed = true }
        }
    }

    private func pointerArea(slices: ChartSlices, frame: CGRect) -> some View {
        Rectangle()
            .fill(.clear)
            .contentShape(.rect)
            .onContinuousHover { phase in
                switch phase {
                case .active(let point): hovered = slices.slice(at: point, in: frame)?.id
                case .ended: hovered = nil
                }
            }
            .gesture(SpatialTapGesture(count: 2).onEnded { tap in
                if let node = slices.slice(at: tap.location, in: frame)?.node { activate(node) }
            })
            .simultaneousGesture(SpatialTapGesture().onEnded { tap in
                if let node = slices.slice(at: tap.location, in: frame)?.node { select(node) }
            })
    }

    @ViewBuilder
    private func centreLabel(for slice: ChartSlices.Slice?) -> some View {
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

    private func legend(slices: ChartSlices, active: ChartSlices.Slice?) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            ForEach(slices.all) { slice in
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
                .opacity(active == nil || active?.id == slice.id ? 1 : 0.55)
                .onHover { inside in
                    if inside { hovered = slice.id } else if hovered == slice.id { hovered = nil }
                }
            }
        }
    }
}

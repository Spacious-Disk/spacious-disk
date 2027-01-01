import SwiftUI

/// The segments of the ring chart for one folder: its eight biggest items, the two
/// special items of a disk, and one grey segment for everything else. Swift Charts
/// selects by click only on macOS, so this type also finds the segment under the pointer.
struct ChartSlices {
    struct Slice: Identifiable {
        let id: String
        let name: String
        let size: Int64
        let color: Color
        let node: FileNode?
    }

    static let otherID = "other"
    /// The hole, as a share of the ring's radius.
    static let innerRatio = 0.64

    let all: [Slice]
    /// The paths of the items that share the grey segment.
    private let small: Set<String>

    init(folder: FileNode) {
        let visible = folder.children.filter { $0.isItem && $0.size > 0 }.prefix(8)
        var slices = visible.map {
            Slice(id: $0.url.path, name: $0.name, size: $0.size,
                  color: Palette.color(for: $0.name), node: $0)
        }
        for node in folder.children where node.isSystemVolumes || node.isUnknown {
            slices.append(Slice(id: node.url.path, name: node.name, size: node.size,
                                color: node.isUnknown ? Palette.unknown : Palette.systemVolumes, node: node))
        }
        let shown = Set(slices.map(\.id))
        let rest = folder.size - slices.reduce(Int64(0)) { $0 + $1.size }
        if rest > 0 {
            slices.append(Slice(id: Self.otherID, name: "Everything else", size: rest,
                                color: Palette.other, node: nil))
        }
        all = slices
        small = Set(folder.children.filter { $0.size > 0 }.map(\.url.path)).subtracting(shown)
    }

    /// The segment that stands for an item in the list, by path or by `otherID`.
    func slice(for item: String?) -> Slice? {
        guard let item else { return nil }
        let id = small.contains(item) ? Self.otherID : item
        return all.first { $0.id == id }
    }

    /// The segment to show: the one under the pointer, then the selected one.
    func active(hovered: String?, selected: String?) -> Slice? {
        slice(for: hovered) ?? slice(for: selected)
    }

    /// The segment under `point`. Swift Charts draws the ring in the middle of
    /// `frame`, clockwise from the top.
    func slice(at point: CGPoint, in frame: CGRect) -> Slice? {
        let radius = min(frame.width, frame.height) / 2
        let dx = point.x - frame.midX, dy = point.y - frame.midY
        let distance = hypot(dx, dy)
        guard radius > 0, distance >= radius * Self.innerRatio, distance <= radius else { return nil }

        var turn = atan2(dx, -dy) / (2 * .pi)
        if turn < 0 { turn += 1 }
        let target = turn * Double(all.reduce(Int64(0)) { $0 + $1.size })
        var running = 0.0
        return all.first {
            running += Double($0.size)
            return target <= running
        }
    }
}

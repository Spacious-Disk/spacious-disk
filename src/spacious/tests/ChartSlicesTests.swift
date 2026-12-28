import CoreGraphics
import Foundation
import Testing
@testable import Spacious

@Suite("Chart segments")
struct ChartSlicesTests {
    private func folder(_ sizes: [Int64]) -> FileNode {
        let base = URL(fileURLWithPath: "/chart")
        let children = sizes.enumerated().map { index, size in
            FileNode(url: base.appendingPathComponent("item\(index)"), isDirectory: false,
                     modified: nil, size: size, itemCount: 1)
        }
        return FileNode(url: base, isDirectory: true, modified: nil, size: sizes.reduce(0, +),
                        itemCount: sizes.count, children: children)
    }

    /// A point on the middle of the ring, with 0 at the top and 0.25 on the right.
    private func point(_ turn: Double, radius: Double = 0.8) -> CGPoint {
        let angle = turn * 2 * .pi
        return CGPoint(x: 150 + 100 * radius * sin(angle), y: 100 - 100 * radius * cos(angle))
    }

    private let frame = CGRect(x: 50, y: 0, width: 200, height: 200)

    @Test("Each point on the ring gives the segment drawn there", arguments: [
        (0.01, "item0"), (0.49, "item0"), (0.51, "item1"), (0.74, "item1"),
        (0.76, "item2"), (0.99, "item2"),
    ])
    func angles(turn: Double, name: String) {
        let slices = ChartSlices(folder: folder([50, 25, 25]))
        #expect(slices.slice(at: point(turn), in: frame)?.name == name)
    }

    @Test("The hole, the corners, and an empty folder have no segment")
    func emptyAreas() {
        let slices = ChartSlices(folder: folder([50, 25, 25]))
        #expect(slices.slice(at: CGPoint(x: 150, y: 100), in: frame) == nil)
        #expect(slices.slice(at: point(0.1, radius: 0.5), in: frame) == nil)
        #expect(slices.slice(at: point(0.1, radius: 1.05), in: frame) == nil)
        #expect(slices.slice(at: CGPoint(x: 51, y: 1), in: frame) == nil)
        #expect(ChartSlices(folder: folder([])).slice(at: point(0.1), in: frame) == nil)
    }

    @Test("The first eight items have their own segment, and the rest share one")
    func rowsToSegments() {
        let root = folder([100, 90, 80, 70, 60, 50, 40, 30, 20, 10])
        let slices = ChartSlices(folder: root)
        let ids = root.children.map { slices.slice(for: $0.url.path)?.id }

        #expect(slices.all.count == 9)
        #expect(Set(ids.prefix(8)).count == 8)
        #expect(ids[8] == ChartSlices.otherID)
        #expect(ids[9] == ChartSlices.otherID)
        #expect(slices.all.last?.size == 30)
    }

    @Test("The item under the pointer wins over the selected row")
    func priority() {
        let root = folder([50, 25, 25])
        let slices = ChartSlices(folder: root)
        let first = root.children[0].url.path
        let second = root.children[1].url.path

        #expect(slices.active(hovered: second, selected: first)?.name == "item1")
        #expect(slices.active(hovered: nil, selected: first)?.name == "item0")
        #expect(slices.active(hovered: "gone", selected: first)?.name == "item0")
        #expect(slices.active(hovered: nil, selected: nil) == nil)
    }

    @Test("An item with size 0 has no segment")
    func emptyItem() {
        let root = folder([90, 80, 70, 60, 50, 40, 30, 20, 10, 0])
        let slices = ChartSlices(folder: root)
        #expect(slices.slice(for: root.children[8].url.path)?.id == ChartSlices.otherID)
        #expect(slices.slice(for: root.children[9].url.path) == nil)
    }
}

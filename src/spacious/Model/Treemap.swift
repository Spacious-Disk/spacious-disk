import CoreGraphics
import Foundation

/// Gives each item of a folder an area as large as its share of the space (ADR-0030).
enum Treemap {
    struct Cell: Identifiable {
        let node: FileNode
        /// The item of the open folder that holds `node`. It sets the colour.
        let top: FileNode
        let rect: CGRect
        let depth: Int
        /// True if the area shows the items inside the folder.
        let isOpen: Bool
        var id: FileNode.ID { node.id }
    }

    static let maxDepth = 4
    /// The strip with the name of an open folder.
    static let titleHeight: CGFloat = 18
    private static let padding: CGFloat = 2
    private static let minimumSide: CGFloat = 3

    /// The areas to draw, each folder before the items inside it.
    static func cells(of folder: FileNode, in size: CGSize) -> [Cell] {
        var cells: [Cell] = []
        add(folder, to: &cells, in: CGRect(origin: .zero, size: size), top: nil, depth: 0)
        return cells
    }

    /// The deepest item at a point.
    static func cell(at point: CGPoint, in cells: [Cell]) -> Cell? {
        cells.last { $0.rect.contains(point) }
    }

    private static func add(_ folder: FileNode, to cells: inout [Cell], in area: CGRect, top: FileNode?, depth: Int) {
        let children = folder.children.filter { $0.size > 0 }.sorted { $0.size > $1.size }
        for (node, rect) in zip(children, split(children.map { Double($0.size) }, in: area)) {
            guard rect.width >= minimumSide, rect.height >= minimumSide else { continue }
            let isOpen = node.canOpen && depth + 1 < maxDepth && rect.width >= 60 && rect.height >= 50
            cells.append(Cell(node: node, top: top ?? node, rect: rect, depth: depth, isOpen: isOpen))
            guard isOpen else { continue }
            let inside = CGRect(x: rect.minX + padding, y: rect.minY + titleHeight,
                                width: rect.width - 2 * padding, height: rect.height - titleHeight - padding)
            add(node, to: &cells, in: inside, top: top ?? node, depth: depth + 1)
        }
    }

    /// The squarified method: it fills rows along the shorter side, and closes a row when
    /// one more item would make the areas longer and thinner. `sizes` runs from big to small.
    static func split(_ sizes: [Double], in area: CGRect) -> [CGRect] {
        let total = sizes.reduce(0, +)
        guard total > 0, area.width > 0, area.height > 0 else { return [] }
        let areas = sizes.map { $0 * area.width * area.height / total }
        var rects: [CGRect] = []
        rects.reserveCapacity(areas.count)
        var rest = area
        var start = 0
        while start < areas.count {
            let side = min(rest.width, rest.height)
            var end = start + 1
            var sum = areas[start]
            var worst = stretch(largest: areas[start], smallest: areas[start], sum: sum, side: side)
            while end < areas.count {
                let next = stretch(largest: areas[start], smallest: areas[end], sum: sum + areas[end], side: side)
                guard next <= worst else { break }
                worst = next
                sum += areas[end]
                end += 1
            }
            let depth = side > 0 ? sum / side : 0
            var offset: CGFloat = 0
            for index in start..<end {
                let length = depth > 0 ? areas[index] / depth : 0
                rects.append(rest.width >= rest.height
                    ? CGRect(x: rest.minX, y: rest.minY + offset, width: depth, height: length)
                    : CGRect(x: rest.minX + offset, y: rest.minY, width: length, height: depth))
                offset += length
            }
            if rest.width >= rest.height {
                rest = CGRect(x: rest.minX + depth, y: rest.minY, width: max(0, rest.width - depth), height: rest.height)
            } else {
                rest = CGRect(x: rest.minX, y: rest.minY + depth, width: rest.width, height: max(0, rest.height - depth))
            }
            start = end
        }
        return rects
    }

    /// The worst ratio of the sides in a row. 1 is a square.
    private static func stretch(largest: Double, smallest: Double, sum: Double, side: CGFloat) -> Double {
        guard side > 0, smallest > 0 else { return .infinity }
        let square = side * side
        return max(square * largest / (sum * sum), sum * sum / (square * smallest))
    }
}

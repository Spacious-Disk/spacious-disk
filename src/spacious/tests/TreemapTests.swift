import Foundation
import Testing
@testable import Spacious

@Suite("Treemap") struct TreemapTests {
    private let size = CGSize(width: 800, height: 600)

    private func file(_ name: String, _ size: Int64) -> FileNode {
        FileNode(in: URL(fileURLWithPath: "/t"), name: name, modified: nil, size: size, itemCount: 1)
    }
    private func folder(_ name: String, _ children: [FileNode]) -> FileNode {
        FileNode(url: URL(fileURLWithPath: "/t/" + name), isDirectory: true, modified: nil,
                 size: children.reduce(0) { $0 + $1.size }, itemCount: children.count, children: children)
    }

    @Test("Each area matches the share of its item") func shares() {
        let root = folder("root", [file("a", 600), file("b", 300), file("c", 100)])
        let cells = Treemap.cells(of: root, in: size)
        #expect(cells.map(\.node.name) == ["a", "b", "c"])
        for cell in cells {
            let share = cell.rect.width * cell.rect.height / (size.width * size.height)
            #expect(abs(share - cell.node.fraction(of: root.size)) < 0.001)
            #expect(CGRect(origin: .zero, size: size).insetBy(dx: -0.01, dy: -0.01).contains(cell.rect))
        }
    }

    @Test("Areas don't overlap and stay close to squares") func squares() {
        let root = folder("root", (1...40).map { file("f\($0)", Int64(4_100 - $0 * 100)) })
        let cells = Treemap.cells(of: root, in: size)
        for (index, cell) in cells.enumerated() {
            for other in cells.dropFirst(index + 1) {
                let shared = cell.rect.intersection(other.rect)
                #expect(shared.isNull || shared.width * shared.height < 0.01)
            }
            #expect(max(cell.rect.width / cell.rect.height, cell.rect.height / cell.rect.width) < 4)
        }
    }

    @Test("The items of a folder sit inside its area, and a point finds the deepest one") func nested() throws {
        let inner = folder("inner", [file("deep", 500), file("other", 200)])
        let root = folder("root", [inner, file("side", 300)])
        let cells = Treemap.cells(of: root, in: size)
        let outer = try #require(cells.first { $0.node === inner })
        let deep = try #require(cells.first { $0.node.name == "deep" })
        #expect(outer.isOpen)
        #expect(outer.rect.contains(deep.rect))
        #expect(deep.top === inner)
        #expect(Treemap.cell(at: CGPoint(x: deep.rect.midX, y: deep.rect.midY), in: cells)?.node === deep.node)
        #expect(Treemap.cell(at: CGPoint(x: outer.rect.midX, y: outer.rect.minY + 4), in: cells)?.node === inner)
        #expect(Treemap.cell(at: CGPoint(x: -5, y: 5), in: cells) == nil)
    }

    @Test("Empty folders, empty items, and tiny spaces draw nothing") func empty() {
        #expect(Treemap.cells(of: folder("root", []), in: size).isEmpty)
        #expect(Treemap.cells(of: folder("root", [file("zero", 0)]), in: size).isEmpty)
        #expect(Treemap.cells(of: folder("root", [file("a", 5)]), in: .zero).isEmpty)
    }
}

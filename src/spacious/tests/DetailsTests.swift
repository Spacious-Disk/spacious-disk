import Foundation
import Testing
@testable import Spacious

@Suite("Details") struct DetailsTests {
    private func file(_ name: String, _ size: Int64, day: Double) -> FileNode {
        FileNode(in: URL(fileURLWithPath: "/t"), name: name, modified: Date(timeIntervalSince1970: day * 86_400), size: size, itemCount: 1)
    }
    private func tree() -> FileNode {
        let small = FileNode(url: URL(fileURLWithPath: "/t/.spacious-aggregate"), name: "9 smaller items", isDirectory: false,
                             isAggregate: true, modified: nil, size: 900, itemCount: 9)
        let sub = FileNode(url: URL(fileURLWithPath: "/t/sub"), isDirectory: true, modified: nil, size: 30, itemCount: 2,
                           children: [file("z", 20, day: 1), file("y", 10, day: 5)])
        return FileNode(url: URL(fileURLWithPath: "/t"), isDirectory: true, modified: nil, size: 1_000, itemCount: 13,
                        children: [small, file("b", 50, day: 2), sub, file("a10", 10, day: 3), file("a9", 10, day: 4)])
    }
    private func names(_ rows: [DetailsRow]?) -> [String] { rows?.map(\.node.name) ?? [] }

    @Test("Each level follows the order, and small items stay last") func order() {
        let bySize = DetailsRow.rows(of: tree(), order: DetailsRow.bySize)
        #expect(names(bySize) == ["b", "sub", "a9", "a10", "9 smaller items"])
        #expect(names(bySize[1].children) == ["z", "y"])

        let byName = DetailsRow.rows(of: tree(), order: [KeyPathComparator(\.name, comparator: .localizedStandard)])
        #expect(names(byName) == ["a9", "a10", "b", "sub", "9 smaller items"])
        #expect(names(byName[3].children) == ["y", "z"])

        let newest = DetailsRow.rows(of: tree(), order: [KeyPathComparator(\.changed, order: .reverse)])
        #expect(names(newest) == ["sub", "a9", "a10", "b", "9 smaller items"])

        let byItems = DetailsRow.rows(of: tree(), order: [KeyPathComparator(\.items, order: .reverse)])
        #expect(names(byItems).first == "sub")
    }

    @Test("Only a folder with items expands, and each row knows its shares") func levels() {
        // The rows look up their parent, so the tree must live on.
        let root = tree()
        let rows = DetailsRow.rows(of: root, order: DetailsRow.bySize)
        #expect(rows[0].children == nil)
        #expect(rows[1].children?.count == 2)
        #expect(rows[0].share == 0.05)
        #expect(rows[1].children?[0].share == 20.0 / 30.0)
        #expect(root.children.count == rows.count)
    }
}

import Foundation
import PDFKit
import Testing
@testable import Spacious

@MainActor @Suite("Reports") struct ReportTests {
    private func file(_ folder: String, _ name: String, _ size: Int64) -> FileNode {
        FileNode(in: URL(fileURLWithPath: folder, isDirectory: true), name: name,
                 modified: Date(timeIntervalSince1970: 0), size: size, itemCount: 1)
    }
    private func folder(_ path: String, _ children: [FileNode]) -> FileNode {
        FileNode(url: URL(fileURLWithPath: path, isDirectory: true), isDirectory: true, modified: nil,
                 size: children.reduce(0) { $0 + $1.size }, itemCount: children.count, children: children)
    }
    private func tree() -> FileNode {
        folder("/t", [
            folder("/t/sub", [folder("/t/sub/deep", [file("/t/sub/deep", "bottom", 4_000)]), file("/t/sub", "a,\"b\"\nc.txt", 3_000)]),
            file("/t", "<script>alert(1)</script>.mov", 2_000),
            file("/t", "=SUM(1).csv", 1_000),
            file("/t", "tiny", 10),
        ])
    }
    private func report(_ root: FileNode, levels: Int? = nil, minimumSize: Int64 = 0) -> Report {
        Report(of: root, scannedAt: Date(timeIntervalSince1970: 86_400), disk: nil, statistics: nil,
               levels: levels, minimumSize: minimumSize)
    }

    /// Reads CSV with quotes, as RFC 4180 describes it.
    private func parse(_ text: String) -> [[String]] {
        var rows: [[String]] = [], row: [String] = [], cell = "", quoted = false
        var characters = Array(text.unicodeScalars)[...]
        while let next = characters.popFirst() {
            if quoted {
                if next == "\"" { if characters.first == "\"" { cell.unicodeScalars.append(next); characters.removeFirst() } else { quoted = false } }
                else { cell.unicodeScalars.append(next) }
            } else if next == "\"" { quoted = true
            } else if next == "," { row.append(cell); cell = ""
            } else if next == "\r" { continue
            } else if next == "\n" { row.append(cell); rows.append(row); row = []; cell = ""
            } else { cell.unicodeScalars.append(next) }
        }
        return rows
    }

    @Test("CSV keeps every name, and no cell starts a formula") func csv() {
        let rows = parse(report(tree()).csv)
        #expect(rows[0] == ["Path", "Kind", "Level", "Bytes", "Share of report", "Items", "Last change"])
        #expect(rows.allSatisfy { $0.count == 7 })
        #expect(rows.dropFirst().map { $0[0] } == ["/t", "/t/sub", "/t/sub/deep", "/t/sub/deep/bottom", "/t/sub/a,\"b\"\nc.txt",
                                                   "/t/<script>alert(1)</script>.mov", "/t/=SUM(1).csv", "/t/tiny"])
        #expect(rows[1][1...4] == ["Folder", "0", "10010", "100.0%"])
        #expect(rows[4][1...6] == ["File", "3", "4000", "40.0%", "1", "1970-01-01"])
        #expect(!rows.joined().contains { "=+-@".contains($0.first ?? "x") })
    }

    @Test("The levels and the smallest size limit a report") func limits() {
        #expect(report(tree(), levels: 1).rows.map(\.name) == ["t", "sub", "<script>alert(1)</script>.mov", "=SUM(1).csv", "tiny"])
        #expect(report(tree(), minimumSize: 2_500).rows.map(\.level) == [0, 1, 2, 3, 2])
    }

    @Test("HTML shows a name as text") func html() {
        let page = report(tree()).html
        #expect(!page.contains("<script"))
        #expect(page.contains("&lt;script&gt;alert(1)&lt;/script&gt;.mov"))
        #expect(page.contains("a,&quot;b&quot;"))
        #expect(page.hasPrefix("<!doctype html>"))
    }

    @Test("PDF has a page for each part of a long list") func pdf() throws {
        let root = folder("/t", (0..<120).map { file("/t", "file \($0).bin", Int64(1_000_000 - $0)) })
        let document = try #require(PDFDocument(data: report(root).pdf()))
        #expect(document.pageCount >= 4)
        #expect(document.string?.contains("file 0.bin") == true)
        #expect(document.string?.contains("file 99.bin") == true)
    }

    @Test("The model reports the open folder") func open() async throws {
        let temp = try TempFolder()
        try temp.file("sub/a.bin", kilobytes: 8)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in nil })
        #expect(model.report() == nil)
        model.start()
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        #expect(model.report()?.statistics?.total.count == 1)
        model.open(try #require(model.root?.children.first))
        #expect(model.report(levels: 1)?.rows.map(\.name) == ["sub", "a.bin"])
        #expect(model.report()?.statistics?.isPartial == true)
    }
}

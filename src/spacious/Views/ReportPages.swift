import SwiftUI

/// Draws a report as the pages of a PDF (ADR-0035).
extension Report {
    private static let page = CGSize(width: 595, height: 842)
    private static let rowsPerPage = 40
    /// The PDF is for reading. The CSV holds every item.
    private static let folderLimit = 200

    @MainActor func pdf() -> Data {
        let data = NSMutableData()
        var box = CGRect(origin: .zero, size: Self.page)
        guard let consumer = CGDataConsumer(data: data),
              let context = CGContext(consumer: consumer, mediaBox: &box, nil) else { return Data() }
        let pages = pages
        for (index, page) in pages.enumerated() {
            let view = page
                .padding(40)
                .frame(width: Self.page.width, height: Self.page.height, alignment: .top)
                .overlay(alignment: .bottom) {
                    Text("Spacious Disk · page \(index + 1) of \(pages.count)")
                        .font(.system(size: 8)).foregroundStyle(.secondary).padding(.bottom, 18)
                }
                .background(.white)
                .environment(\.colorScheme, .light)
            context.beginPDFPage(nil)
            ImageRenderer(content: view).render { _, draw in draw(context) }
            context.endPDFPage()
        }
        context.closePDF()
        return data as Data
    }

    @MainActor private var pages: [AnyView] {
        let all = Array(rows.filter { $0.kind != "File" }.dropFirst())
        // A folder is never smaller than its items, so the largest ones include their parents.
        let largestFirst = all.indices.sorted { (all[$0].size, $1) > (all[$1].size, $0) }
        let folders = largestFirst.prefix(Self.folderLimit).sorted().map { all[$0] }
        let isCut = all.count > folders.count
        let note = isCut ? "The \(folders.count.formatted()) largest of \(all.count.formatted()). A CSV or HTML report lists them all." : ""
        var pages = [AnyView(ReportCover(report: self))]
        for start in stride(from: 0, to: folders.count, by: Self.rowsPerPage) {
            let part = folders[start..<min(start + Self.rowsPerPage, folders.count)]
            pages.append(AnyView(ReportList(title: "Folders", note: start == 0 ? note : "", lines: part.map {
                ReportLine(name: $0.name, indent: $0.level - 1, detail: "", size: $0.size, share: $0.share)
            })))
        }
        for start in stride(from: 0, to: largest.count, by: Self.rowsPerPage) {
            let part = largest[start..<min(start + Self.rowsPerPage, largest.count)]
            pages.append(AnyView(ReportList(title: "Largest files", lines: part.map {
                ReportLine(name: $0.name, indent: 0, detail: $0.location, size: $0.size,
                           share: Double($0.size) / Double(max(1, size)))
            })))
        }
        return pages
    }
}

private struct ReportCover: View {
    let report: Report

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(report.title).font(.system(size: 24, weight: .semibold))
            Text(report.path).font(.system(size: 10)).foregroundStyle(.secondary)
            Text(report.summary).font(.system(size: 10))
            section("Largest items", lines: report.rows.filter { $0.level == 1 }.prefix(12).map {
                ReportLine(name: $0.name, indent: 0, detail: "", size: $0.size, share: $0.share)
            })
            if let statistics = report.statistics {
                let total = Double(max(1, statistics.total.bytes))
                section("Kinds", lines: statistics.kinds.map {
                    ReportLine(name: $0.kind.title, indent: 0, detail: "\($0.tally.count.formatted()) files", size: $0.tally.bytes,
                               share: Double($0.tally.bytes) / total)
                })
                section("Time since the last change", lines: statistics.ages.filter { $0.tally.count > 0 }.map {
                    ReportLine(name: $0.group.title, indent: 0, detail: "\($0.tally.count.formatted()) files", size: $0.tally.bytes,
                               share: Double($0.tally.bytes) / total)
                })
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func section(_ title: String, lines: [ReportLine]) -> some View {
        ReportList(title: title, lines: lines).padding(.top, 10)
    }
}

private struct ReportList: View {
    let title: String
    var note = ""
    let lines: [ReportLine]

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.system(size: 13, weight: .semibold)).padding(.bottom, 2)
            if !note.isEmpty { Text(note).font(.system(size: 9)).foregroundStyle(.secondary) }
            ForEach(Array(lines.enumerated()), id: \.offset) { $0.element }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct ReportLine: View {
    let name: String
    let indent: Int
    let detail: String
    let size: Int64
    let share: Double

    var body: some View {
        HStack(spacing: 8) {
            Text(name.replacingOccurrences(of: "\n", with: " ")).lineLimit(1).truncationMode(.middle)
                .padding(.leading, CGFloat(min(8, max(0, indent))) * 10)
            Spacer(minLength: 4)
            if !detail.isEmpty {
                Text(detail).foregroundStyle(.secondary).lineLimit(1).truncationMode(.head)
                    .frame(maxWidth: 190, alignment: .trailing)
            }
            Capsule().fill(Color(white: 0.9)).frame(width: 60, height: 4)
                .overlay(alignment: .leading) {
                    Capsule().fill(Color(nsColor: NSColor(hex: 0x4F8A8B))).frame(width: max(1, 60 * min(1, share)), height: 4)
                }
            Text(size.bytes).monospacedDigit().frame(width: 62, alignment: .trailing)
        }
        .font(.system(size: 9))
        .frame(height: 14)
    }
}

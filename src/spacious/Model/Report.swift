import Foundation

/// The results of one folder, ready to leave the app (ADR-0035).
struct Report: Sendable {
    enum Format: String, CaseIterable, Identifiable, Sendable {
        case csv = "CSV"
        case html = "HTML"
        case pdf = "PDF"
        var id: String { rawValue }
        var fileExtension: String { rawValue.lowercased() }
    }

    struct Row: Sendable {
        let path: String
        let name: String
        let kind: String
        let level: Int
        let size: Int64
        let share: Double
        let items: Int
        let changed: Date?
    }

    let title: String
    let path: String
    let scannedAt: Date
    let disk: VolumeInfo?
    let size: Int64
    let items: Int
    /// Each folder before its items, biggest first.
    let rows: [Row]
    let largest: [LargeFile]
    let statistics: ScanStatistics?

    /// `levels` counts from the items of the folder. Nil means every level.
    init(of root: FileNode, scannedAt: Date, disk: VolumeInfo?, statistics: ScanStatistics?,
         levels: Int? = nil, minimumSize: Int64 = 0) {
        title = root.name
        path = root.url.path
        self.scannedAt = scannedAt
        self.disk = disk
        size = root.size
        items = root.itemCount
        self.statistics = statistics
        largest = root.largestFiles(limit: 100)

        var rows: [Row] = []
        // A stack keeps a deep tree from filling the call stack.
        var pending: [(node: FileNode, level: Int)] = [(root, 0)]
        while let (node, level) = pending.popLast() {
            // A group has no path of its own, so the line names its folder.
            let path = node.isItem ? node.url.path
                                   : (node.parent?.url.path ?? "") + " (\(node.name))"
            rows.append(Row(path: path, name: node.name, kind: Self.kind(of: node), level: level, size: node.size,
                            share: node.fraction(of: root.size), items: node.itemCount, changed: node.lastChange ?? node.modified))
            guard node.isItem, level < levels ?? .max else { continue }
            for child in node.children.reversed() where child.size >= minimumSize { pending.append((child, level + 1)) }
        }
        self.rows = rows
    }

    private static func kind(of node: FileNode) -> String {
        if !node.isItem { return "Group" }
        return node.isDirectory ? "Folder" : node.isPackage ? "Bundle" : "File"
    }

    // MARK: CSV

    /// RFC 4180. Each path starts with a slash, so a spreadsheet never takes one for a formula.
    var csv: String {
        func cell(_ text: String) -> String {
            // A line break counts as one character with the sign before it, so look at the scalars.
            let special: Set<Unicode.Scalar> = [",", "\"", "\n", "\r"]
            guard text.unicodeScalars.contains(where: special.contains) else { return text }
            return "\"" + text.replacingOccurrences(of: "\"", with: "\"\"") + "\""
        }
        var lines = ["Path,Kind,Level,Bytes,Share of report,Items,Last change"]
        for row in rows {
            lines.append([cell(row.path), row.kind, String(row.level), String(row.size), Self.percent(row.share),
                          String(row.items), Self.day(row.changed)].joined(separator: ","))
        }
        return lines.joined(separator: "\r\n") + "\r\n"
    }

    private static func percent(_ share: Double) -> String { String(format: "%.1f%%", share * 100) }

    private static func day(_ date: Date?) -> String {
        date?.formatted(.iso8601.year().month().day()) ?? ""
    }

    // MARK: Text

    /// Lines for a terminal, with the size in front of each name.
    var text: String {
        var lines = [path, summary, ""]
        for row in rows {
            let size = row.size.bytes, share = Self.percent(row.share)
            lines.append(String(repeating: " ", count: max(0, 10 - size.count)) + size
                         + String(repeating: " ", count: max(1, 8 - share.count)) + share + "  "
                         + String(repeating: "  ", count: row.level)
                         + row.name.components(separatedBy: .controlCharacters).joined(separator: "?")
                         + (row.kind == "Folder" ? "/" : ""))
        }
        return lines.joined(separator: "\n") + "\n"
    }

    // MARK: HTML

    /// One page with its own styles and no script.
    var html: String {
        func text(_ value: String) -> String {
            value.replacingOccurrences(of: "&", with: "&amp;").replacingOccurrences(of: "<", with: "&lt;")
                .replacingOccurrences(of: ">", with: "&gt;").replacingOccurrences(of: "\"", with: "&quot;")
                .replacingOccurrences(of: "'", with: "&#39;")
        }
        func table(_ caption: String, _ head: [String], _ lines: [String]) -> String {
            guard !lines.isEmpty else { return "" }
            return "<h2>\(text(caption))</h2><table><thead><tr>" + head.map { "<th>\(text($0))</th>" }.joined()
                + "</tr></thead><tbody>\n" + lines.joined(separator: "\n") + "\n</tbody></table>\n"
        }
        func bar(_ share: Double) -> String {
            "<td class=\"bar\"><i style=\"width:\(String(format: "%.1f", min(1, max(0, share)) * 100))%\"></i></td>"
        }
        let folders = rows.map { row in
            "<tr><td title=\"\(text(row.path))\" style=\"padding-left:\(row.level * 18 + 8)px\">\(text(row.name))</td>"
                + "<td class=\"n\">\(row.size.bytes)</td>\(bar(row.share))<td class=\"n\">\(Self.percent(row.share))</td>"
                + "<td class=\"n\">\(row.items.formatted())</td><td class=\"n\">\(Self.day(row.changed))</td></tr>"
        }
        let files = largest.map { file in
            "<tr><td>\(text(file.name))</td><td class=\"n\">\(file.size.bytes)</td><td class=\"n\">\(Self.day(file.modified))</td>"
                + "<td>\(text(file.url.deletingLastPathComponent().path))</td></tr>"
        }
        let total = Double(max(1, statistics?.total.bytes ?? 1))
        func tally(_ name: String, _ tally: Tally) -> String {
            let share = Double(tally.bytes) / total
            return "<tr><td>\(text(name))</td><td class=\"n\">\(tally.bytes.bytes)</td>\(bar(share))"
                + "<td class=\"n\">\(Self.percent(share))</td><td class=\"n\">\(tally.count.formatted())</td></tr>"
        }
        let head = ["Name", "Size", "", "Share", "Files"]
        return """
        <!doctype html>
        <html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width">
        <title>\(text(title)) - Spacious Disk report</title>
        <style>
        :root { color-scheme: light dark; }
        body { font: 14px -apple-system, system-ui, sans-serif; max-width: 1000px; margin: 32px auto; padding: 0 20px; }
        h1 { font-size: 24px; margin: 0 0 4px; } h2 { font-size: 17px; margin: 32px 0 8px; } p { color: #7c818b; margin: 2px 0; }
        table { border-collapse: collapse; width: 100%; } th { text-align: left; font-weight: 600; }
        th, td { padding: 4px 8px; border-bottom: 1px solid #8883; overflow-wrap: anywhere; }
        .n { text-align: right; white-space: nowrap; font-variant-numeric: tabular-nums; }
        .bar { width: 110px; } .bar i { display: block; height: 6px; border-radius: 3px; background: #4f8a8b; min-width: 2px; }
        </style></head><body>
        <h1>\(text(title))</h1>
        <p>\(text(path))</p>
        <p>\(text(summary))</p>
        \(table("Folders", ["Name", "Size", "", "Share", "Items", "Last change"], folders))\
        \(table("Largest files", ["Name", "Size", "Last change", "Folder"], files))\
        \(table("Kinds", head, statistics?.kinds.map { tally($0.kind.title, $0.tally) } ?? []))\
        \(table("Time since the last change", head, statistics?.ages.filter { $0.tally.count > 0 }.map { tally($0.group.title, $0.tally) } ?? []))\
        </body></html>
        """
    }

    /// The line under the title.
    var summary: String {
        var parts = ["\(size.bytes) in \(items.formatted()) items"]
        if let disk { parts.append("\(disk.available.bytes) available of \(disk.total.bytes)") }
        parts.append("scanned \(scannedAt.formatted(date: .long, time: .shortened))")
        return parts.joined(separator: ", ")
    }

    /// Writes the text off the main actor, because a large scan takes seconds.
    @MainActor func data(as format: Format) async -> Data {
        if format == .pdf { return pdf() }
        return await Task.detached(priority: .userInitiated) { text(as: format) }.value
    }

    private func text(as format: Format) -> Data {
        switch format {
        // Excel needs the mark to read the text as UTF-8.
        case .csv: Data("\u{FEFF}".utf8) + Data(csv.utf8)
        case .html: Data(html.utf8)
        case .pdf: Data()
        }
    }
}

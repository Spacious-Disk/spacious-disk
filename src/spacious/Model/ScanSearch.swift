import Foundation

/// Finds items anywhere in the tree of a scan (ADR-0032).
struct ScanSearch: Equatable, Sendable {
    enum Pattern: String, CaseIterable, Identifiable, Sendable {
        case text = "Contains"
        case wildcard = "Wildcards"
        case regex = "Regular Expression"
        var id: String { rawValue }
    }

    enum Items: String, CaseIterable, Identifiable, Sendable {
        case all = "Files and Folders"
        case files = "Files"
        case folders = "Folders"
        var id: String { rawValue }
    }

    enum Size: Int64, CaseIterable, Identifiable, Sendable {
        case any = 0
        case mb1 = 1_000_000
        case mb10 = 10_000_000
        case mb100 = 100_000_000
        case gb1 = 1_000_000_000
        var id: Int64 { rawValue }
        var title: String { self == .any ? "Any Size" : "From \(rawValue.bytes)" }
    }

    struct InvalidPattern: Error {}

    var text = ""
    var pattern: Pattern = .text
    var items: Items = .all
    var size: Size = .any
    /// Any kind but "All Kinds" leaves out folders.
    var kind: FileFilter.Kind = .any
    var age: FileFilter.Age = .any

    private var words: String { text.trimmingCharacters(in: .whitespaces) }
    var isOn: Bool { !words.isEmpty || items != .all || size != .any || kind != .any || age != .any }

    /// A flat copy of the tree. The main thread takes it, and another one searches it.
    struct Index: Sendable {
        struct Entry: Sendable {
            let node: FileNode
            let size: Int64
        }
        let entries: [Entry]
        /// The items that the scan folded away, which a search can't find.
        let folded: Int

        init(of root: FileNode) {
            var entries: [Entry] = []
            var folded = 0
            var pending = [root]
            while let folder = pending.popLast() {
                for child in folder.children {
                    if child.isAggregate { folded += child.itemCount }
                    guard child.isItem else { continue }
                    entries.append(Entry(node: child, size: child.size))
                    if child.isDirectory { pending.append(child) }
                }
            }
            self.entries = entries.sorted { $0.size > $1.size }
            self.folded = folded
        }
    }

    struct Results: Sendable {
        /// Biggest first, up to the limit.
        var hits: [FileNode] = []
        /// Every match.
        var count = 0
    }

    static let limit = 1_000

    func run(on index: Index, limit: Int = Self.limit, now: Date = .now) throws -> Results {
        let matches = try matcher()
        // macOS takes a while to name the type of an extension, so each one is asked once.
        var kinds: [String: FileFilter.Kind] = [:]
        func lookUp(_ node: FileNode) -> FileFilter.Kind {
            let name = ScanStatistics.fileExtension(of: node.name)
            if let known = kinds[name] { return known }
            let kind = FileFilter.Kind(fileExtension: name)
            kinds[name] = kind
            return kind
        }
        var results = Results()
        for (position, entry) in index.entries.enumerated() {
            // The biggest items come first, so the rest is smaller still.
            if entry.size < size.rawValue { break }
            if position % 4_096 == 0 { try Task.checkCancellation() }
            let node = entry.node
            if items == .files && node.isDirectory || items == .folders && !node.isDirectory { continue }
            if kind != .any {
                guard !node.isDirectory, lookUp(node) == kind else { continue }
            }
            if age != .any {
                guard let changed = node.lastChange ?? node.modified,
                      now.timeIntervalSince(changed) >= age.days * 86_400 else { continue }
            }
            guard matches(node) else { continue }
            results.count += 1
            if results.hits.count < limit { results.hits.append(node) }
        }
        return results
    }

    private func matcher() throws -> (FileNode) -> Bool {
        let words = words
        guard !words.isEmpty else { return { _ in true } }
        switch pattern {
        case .text:
            let options: String.CompareOptions = [.caseInsensitive, .diacriticInsensitive]
            if words.contains("/") {
                // The items of one folder share its path, so each path is searched once. The
                // end of it can still match together with the name.
                var folders: [ObjectIdentifier: (matches: Bool, end: String)] = [:]
                return { node in
                    guard let parent = node.parent else { return false }
                    let folder: (matches: Bool, end: String)
                    if let known = folders[ObjectIdentifier(parent)] {
                        folder = known
                    } else {
                        let path = parent.url.path
                        let full = path.hasSuffix("/") ? path : path + "/"
                        folder = (full.range(of: words, options: options) != nil, String(full.suffix(words.count)))
                        folders[ObjectIdentifier(parent)] = folder
                    }
                    return folder.matches || (folder.end + node.name).range(of: words, options: options) != nil
                }
            }
            return { $0.name.range(of: words, options: options) != nil }
        case .wildcard:
            let parts = words.split(separator: ";").map { part in
                NSRegularExpression.escapedPattern(for: part.trimmingCharacters(in: .whitespaces))
                    .replacingOccurrences(of: "\\*", with: ".*")
                    .replacingOccurrences(of: "\\?", with: ".")
            }
            return try Self.expression("^(?:" + parts.filter { !$0.isEmpty }.joined(separator: "|") + ")$")
        case .regex:
            return try Self.expression(words)
        }
    }

    private static func expression(_ pattern: String) throws -> (FileNode) -> Bool {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { throw InvalidPattern() }
        return { node in
            let name = node.name
            return regex.firstMatch(in: name, range: NSRange(name.startIndex..., in: name)) != nil
        }
    }
}

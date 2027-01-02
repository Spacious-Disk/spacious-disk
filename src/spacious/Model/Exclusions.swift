import Foundation

/// What a scan leaves out (ADR-0037). Each line of the preference is one rule: a path, or a
/// name in which `*` and `?` stand for any text and for any character.
struct Exclusions: Sendable {
    /// The names to skip in a folder, by the path of that folder.
    private var paths: [String: Set<String>] = [:]
    private var names = Set<String>()
    private var patterns: [String] = []

    var isEmpty: Bool { paths.isEmpty && names.isEmpty && patterns.isEmpty }

    init(_ text: String = "") {
        for line in Self.lines(text) {
            if Self.isPath(line) {
                let path = ((line as NSString).expandingTildeInPath as NSString).standardizingPath.lowercased() as NSString
                guard path.length > 1 else { continue }
                paths[path.deletingLastPathComponent, default: []].insert(path.lastPathComponent)
            } else if line.contains(where: { $0 == "*" || $0 == "?" }) {
                // fnmatch gives a bracket and a backslash a meaning of their own.
                patterns.append(line.lowercased().replacingOccurrences(of: "\\", with: "\\\\")
                    .replacingOccurrences(of: "[", with: "\\["))
            } else {
                names.insert(line.lowercased())
            }
        }
    }

    static func isPath(_ line: String) -> Bool { line.hasPrefix("/") || line.hasPrefix("~") }

    /// The rules in the order of the user, each one once.
    static func lines(_ text: String) -> [String] {
        var seen = Set<String>()
        return text.split(whereSeparator: \.isNewline).map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty && seen.insert($0).inserted }
    }

    static func adding(_ line: String, to text: String) -> String { lines(text + "\n" + line).joined(separator: "\n") }

    static func removing(_ line: String, from text: String) -> String {
        lines(text).filter { $0 != line }.joined(separator: "\n")
    }

    func skips(_ name: String, in folder: String) -> Bool {
        let name = name.lowercased()
        if names.contains(name) { return true }
        if !paths.isEmpty, paths[folder.lowercased()]?.contains(name) == true { return true }
        return patterns.contains { fnmatch($0, name, 0) == 0 }
    }
}

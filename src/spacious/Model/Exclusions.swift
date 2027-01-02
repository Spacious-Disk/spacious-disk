import Foundation

/// What a scan leaves out (ADR-0037). Each line of the preference is one rule: a path, or a
/// name in which `*` and `?` stand for any text and for any character.
struct Exclusions: Sendable {
    /// The names to skip in a folder, by the path of that folder.
    private var paths: [String: Set<String>] = [:]
    private var names = Set<String>()
    private var patterns: [[Character]] = []

    var isEmpty: Bool { paths.isEmpty && names.isEmpty && patterns.isEmpty }

    init(_ text: String = "") {
        for line in Self.lines(text) {
            if Self.isPath(line) {
                // standardizingPath would drop /private, but a scan reports it.
                let parts = (line as NSString).expandingTildeInPath.lowercased().split(separator: "/").map(String.init)
                guard let name = parts.last else { continue }
                paths["/" + parts.dropLast().joined(separator: "/"), default: []].insert(name)
            } else if line.contains(where: { $0 == "*" || $0 == "?" }) {
                patterns.append(Array(line.lowercased()))
            } else {
                names.insert(line.lowercased())
            }
        }
    }

    static func isPath(_ line: String) -> Bool { line.hasPrefix("/") || line == "~" || line.hasPrefix("~/") }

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
        guard !patterns.isEmpty else { return false }
        let characters = Array(name)
        return patterns.contains { Self.matches(characters, $0) }
    }

    /// Compares characters, so an accent counts as a part of its letter in both Unicode forms.
    private static func matches(_ name: [Character], _ pattern: [Character]) -> Bool {
        var at = 0, rule = 0
        /// Where the last `*` stands, and how much of the name it covers so far.
        var star: (rule: Int, at: Int)?
        while at < name.count {
            if rule < pattern.count, pattern[rule] == "*" {
                star = (rule, at)
                rule += 1
            } else if rule < pattern.count, pattern[rule] == "?" || pattern[rule] == name[at] {
                at += 1
                rule += 1
            } else if let last = star {
                star = (last.rule, last.at + 1)
                at = last.at + 1
                rule = last.rule + 1
            } else {
                return false
            }
        }
        return pattern[rule...].allSatisfy { $0 == "*" }
    }
}

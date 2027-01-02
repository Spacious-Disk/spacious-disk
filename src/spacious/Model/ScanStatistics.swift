import Foundation

/// The number and the size of the files in one group.
struct Tally: Codable, Equatable, Sendable {
    var count = 0
    var bytes: Int64 = 0

    mutating func add(count: Int = 1, bytes: Int64) {
        self.count += count
        self.bytes += bytes
    }
}

/// The time since the last change of a file.
enum AgeGroup: Int, CaseIterable, Codable, Identifiable, Sendable {
    case month, halfYear, year, twoYears, fiveYears, older, unknown
    var id: Int { rawValue }

    var title: String {
        switch self {
        case .month: "Last 30 days"
        case .halfYear: "1 to 6 months"
        case .year: "6 to 12 months"
        case .twoYears: "1 to 2 years"
        case .fiveYears: "2 to 5 years"
        case .older: "Over 5 years"
        case .unknown: "Unknown"
        }
    }

    init(of modified: Date?, now: Date) {
        guard let modified else { self = .unknown; return }
        switch now.timeIntervalSince(modified) / 86_400 {
        case ..<30: self = .month
        case ..<183: self = .halfYear
        case ..<365: self = .year
        case ..<730: self = .twoYears
        case ..<1_826: self = .fiveYears
        default: self = .older
        }
    }
}

/// The files of a scan by extension and by age, as of the end of the scan (ADR-0031).
struct ScanStatistics: Codable, Equatable, Sendable {
    struct Extension: Codable, Equatable, Identifiable, Sendable {
        /// Lower case, or empty for a file without one.
        let name: String
        let count: Int
        let bytes: Int64
        var id: String { name }
        var kind: FileFilter.Kind { FileFilter.Kind(fileExtension: name) }
        var title: String { name.isEmpty ? "No extension" : "." + name }
    }

    static let extensionLimit = 300

    /// Biggest first.
    let extensions: [Extension]
    /// The extensions past the limit, together.
    let rest: Tally
    private let ageTallies: [Tally]
    /// True if the figures come from a tree that folded its small files away.
    let isPartial: Bool

    var total: Tally {
        extensions.reduce(into: rest) { $0.add(count: $1.count, bytes: $1.bytes) }
    }

    /// Every age group, newest first.
    var ages: [(group: AgeGroup, tally: Tally)] {
        AgeGroup.allCases.map { ($0, ageTallies.indices.contains($0.rawValue) ? ageTallies[$0.rawValue] : Tally()) }
    }

    /// The kinds with at least one file, biggest first.
    var kinds: [(kind: FileFilter.Kind, tally: Tally)] {
        var tallies: [FileFilter.Kind: Tally] = [:]
        for item in extensions { tallies[item.kind, default: Tally()].add(count: item.count, bytes: item.bytes) }
        if rest.count > 0 { tallies[.other, default: Tally()].add(count: rest.count, bytes: rest.bytes) }
        return tallies.map { ($0.key, $0.value) }.sorted { ($0.1.bytes, $0.0.rawValue) > ($1.1.bytes, $1.0.rawValue) }
    }

    /// The part after the last dot. A longer text or one with a space is a part of the name.
    static func fileExtension(of name: String) -> String {
        let text = name.utf8
        guard let dot = text.lastIndex(of: UInt8(ascii: ".")), dot != text.startIndex else { return "" }
        let end = text[text.index(after: dot)...]
        guard !end.isEmpty, end.count <= 15, !end.contains(UInt8(ascii: " ")) else { return "" }
        return String(name[name.index(after: dot)...]).lowercased()
    }

    /// One file, ready to count.
    struct Entry: Sendable {
        let fileExtension: String
        let bytes: Int64
        let age: AgeGroup

        init(name: String, bytes: Int64, modified: Date?, now: Date) {
            fileExtension = ScanStatistics.fileExtension(of: name)
            self.bytes = bytes
            age = AgeGroup(of: modified, now: now)
        }
    }

    struct Counter: Sendable {
        let now = Date.now
        private var extensions: [String: Tally] = [:]
        private var ages = [Tally](repeating: Tally(), count: AgeGroup.allCases.count)

        mutating func add(_ entry: Entry) {
            extensions[entry.fileExtension, default: Tally()].add(bytes: entry.bytes)
            ages[entry.age.rawValue].add(bytes: entry.bytes)
        }

        mutating func add(name: String, bytes: Int64, modified: Date?) {
            add(Entry(name: name, bytes: bytes, modified: modified, now: now))
        }

        var statistics: ScanStatistics { make(isPartial: false) }

        func make(isPartial: Bool) -> ScanStatistics {
            let sorted = extensions.map { Extension(name: $0.key, count: $0.value.count, bytes: $0.value.bytes) }
                .sorted { ($0.bytes, $1.name) > ($1.bytes, $0.name) }
            let rest = sorted.dropFirst(extensionLimit).reduce(into: Tally()) { $0.add(count: $1.count, bytes: $1.bytes) }
            return ScanStatistics(extensions: Array(sorted.prefix(extensionLimit)), rest: rest,
                                  ageTallies: ages, isPartial: isPartial)
        }
    }
}

extension ScanStatistics {
    /// Counts the files that a tree still holds.
    init(of root: FileNode) {
        var counter = Counter()
        var pending = [root]
        while let folder = pending.popLast() {
            for child in folder.children where child.isItem {
                if child.isDirectory {
                    pending.append(child)
                } else {
                    counter.add(name: child.name, bytes: child.size, modified: child.lastChange ?? child.modified)
                }
            }
        }
        self = counter.make(isPartial: true)
    }
}

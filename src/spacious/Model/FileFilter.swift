import Foundation
import UniformTypeIdentifiers

/// Narrows the list of the largest files. It covers only the files that the scan kept
/// (ADR-0027).
struct FileFilter: Equatable {
    enum Kind: String, CaseIterable, Identifiable {
        case any = "All Kinds"
        case video = "Videos"
        case image = "Images"
        case audio = "Audio"
        case archive = "Archives and Disk Images"
        case document = "Documents"
        case app = "Apps"
        case other = "Other"
        var id: String { rawValue }
        /// A short name for the statistics.
        var title: String { self == .archive ? "Archives" : rawValue }

        /// macOS links an extension to a type. Some of these types need an app that
        /// declares them, so the extensions below have a fixed kind.
        private static let fixed: [String: Kind] = [
            "mkv": .video, "webm": .video, "avi": .video, "wmv": .video,
            "7z": .archive, "rar": .archive, "xz": .archive, "zst": .archive, "iso": .archive, "xip": .archive,
            // macOS calls every .bin file an old kind of archive.
            "bin": .other,
            "docx": .document, "xlsx": .document, "pptx": .document,
        ]
        private static let types: [(UTType, Kind)] = [
            (.application, .app), (.diskImage, .archive), (.archive, .archive), (.image, .image), (.audio, .audio),
            (.audiovisualContent, .video), (.pdf, .document), (.text, .document), (.compositeContent, .document),
            (.presentation, .document), (.spreadsheet, .document),
        ]

        init(of file: LargeFile) { self.init(fileExtension: file.url.pathExtension.lowercased()) }

        init(fileExtension name: String) {
            if let kind = Self.fixed[name] {
                self = kind
            } else if let type = UTType(filenameExtension: name) {
                self = Self.types.first { type.conforms(to: $0.0) }?.1 ?? .other
            } else {
                self = .other
            }
        }
    }

    enum Age: String, CaseIterable, Identifiable {
        case any = "Any Age"
        case sixMonths = "Unchanged for 6 Months"
        case oneYear = "Unchanged for 1 Year"
        case twoYears = "Unchanged for 2 Years"
        var id: String { rawValue }

        var days: Double {
            switch self {
            case .any: 0
            case .sixMonths: 183
            case .oneYear: 365
            case .twoYears: 730
            }
        }
    }

    var text = ""
    /// Only files with this extension, in lowercase. The statistics set it.
    var fileExtension = ""
    var kind: Kind = .any
    var age: Age = .any

    private var words: String { text.trimmingCharacters(in: .whitespaces) }
    var isOn: Bool { !words.isEmpty || !fileExtension.isEmpty || kind != .any || age != .any }

    func apply(to files: [LargeFile], now: Date = .now) -> [LargeFile] {
        guard isOn else { return files }
        let words = words
        return files.filter { file in
            if age != .any {
                guard let modified = file.modified, now.timeIntervalSince(modified) >= age.days * 86_400 else { return false }
            }
            guard words.isEmpty || file.name.localizedStandardContains(words)
                    || file.location.localizedStandardContains(words) else { return false }
            guard fileExtension.isEmpty || ScanStatistics.fileExtension(of: file.name) == fileExtension else { return false }
            return kind == .any || Kind(of: file) == kind
        }
    }

    /// The selected files that the user can see. A command must leave the others alone.
    func apply(to files: [LargeFile], now: Date = .now, selection: Set<LargeFile.ID>) -> [LargeFile] {
        apply(to: files, now: now).filter { selection.contains($0.id) }
    }
}

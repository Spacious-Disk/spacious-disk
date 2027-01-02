import Foundation

/// Runs a scan without a window (ADR-0038). The app starts it for the first argument
/// `scan`, `--help`, or `--version`.
@MainActor
struct CommandLineTool {
    static let usage = """
    Usage: Spacious scan <folder> [options]

    Scans a folder or disk and writes a report.

      --output <file>         Write to a new file. Its extension sets the format.
      --replace               Let --output overwrite a file.
      --format <format>       text, csv, html, or pdf. The default is text.
      --levels <number>       Stop after this many levels. The default is 2 for text, and all otherwise.
      --minimum-size <size>   Leave out smaller items, such as 10MB.
      --remember              Add the scan to the history that the app shows.
      --help                  Show this text.
      --version               Show the version.

    The command uses the settings of the app. Exit codes: 0 for success, 1 for a failed scan or file, 2 for a wrong option.
    """

    /// macOS passes arguments of its own to an app, so look for exact words only.
    nonisolated static func isCommand(_ arguments: [String]) -> Bool {
        arguments.count > 1 && ["scan", "--help", "--version"].contains(arguments[1])
    }

    private struct Mistake: Error { let text: String }

    private enum Format { case text, report(Report.Format) }

    private struct Options {
        var folder = ""
        var output: URL?
        var format: Format?
        var levels: Int?
        var minimumSize: Int64 = 0
        var replaces = false
        var remembers = false
    }

    /// Where `--remember` keeps the scan.
    let store: ScanStore?
    let write: (Data) -> Void
    let complain: (String) -> Void

    init(store: ScanStore? = .standard,
         write: @escaping (Data) -> Void = { try? FileHandle.standardOutput.write(contentsOf: $0) },
         complain: @escaping (String) -> Void = { try? FileHandle.standardError.write(contentsOf: Data(($0 + "\n").utf8)) }) {
        self.store = store
        self.write = write
        self.complain = complain
    }

    /// Returns the exit code.
    func run(_ arguments: [String]) async -> Int32 {
        if arguments.contains("--help") { write(Data((Self.usage + "\n").utf8)); return 0 }
        if arguments.first == "--version" {
            let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
            write(Data("Spacious Disk \(version ?? "development build")\n".utf8))
            return 0
        }
        let options: Options
        do { options = try Self.parse(arguments) } catch {
            complain((error as? Mistake)?.text ?? error.localizedDescription)
            complain("Run with --help to see the options.")
            return 2
        }
        return await scan(options)
    }

    private func scan(_ options: Options) async -> Int32 {
        var folder = URL(fileURLWithPath: (options.folder as NSString).expandingTildeInPath, isDirectory: true).standardizedFileURL
        var isDirectory: ObjCBool = false
        guard FileManager.default.fileExists(atPath: folder.path, isDirectory: &isDirectory), isDirectory.boolValue else {
            complain("There is no folder at \(folder.path).")
            return 1
        }
        // A scan skips symbolic links, also the one that the user names.
        if (try? folder.resourceValues(forKeys: [.isSymbolicLinkKey]).isSymbolicLink) == true, let real = realpath(folder.path, nil) {
            folder = URL(fileURLWithPath: String(cString: real), isDirectory: true)
            free(real)
        }
        // Look before the scan, because the scan can take minutes.
        if let output = options.output, !options.replaces, FileManager.default.fileExists(atPath: output.path) {
            complain("\(output.path) exists. Use --replace to overwrite it.")
            return 1
        }
        let model = ScanModel(location: folder.path == "/" ? .startupDisk : .custom(folder),
                              store: options.remembers ? store : nil)
        model.start()
        while model.isScanning { try? await Task.sleep(for: .milliseconds(50)) }
        await model.saving?.value
        if model.skippedList.contains(where: { $0.path == folder.path }) {
            complain("macOS refused to open \(folder.path).")
            return 1
        }
        if model.skippedFolders > 0 {
            complain("\(SkippedFoldersNotice.title(for: model.skippedFolders) ?? ""). Full Disk Access for the program that runs this command opens most of them.")
        }
        if options.remembers, !ScanStore.keeps(folder.path) {
            complain("The app didn't keep this scan. It keeps no scan of an external disk, and none while the setting is off.")
        }
        let data: Data
        switch options.format ?? .text {
        case .text:
            guard let report = model.report(levels: options.levels ?? 2, minimumSize: options.minimumSize) else { return 1 }
            data = Data(report.text.utf8)
        case .report(let format):
            guard let report = model.report(levels: options.levels, minimumSize: options.minimumSize) else { return 1 }
            // The mark at the start of a CSV file is for Excel. In a pipe, it breaks the first name.
            if options.output == nil, format == .csv { data = Data(report.csv.utf8) } else { data = await report.data(as: format) }
        }
        guard let output = options.output else { write(data); return 0 }
        do {
            // A file can appear during the scan, so the write checks again.
            try data.write(to: output, options: options.replaces ? .atomic : .withoutOverwriting)
            return 0
        } catch {
            complain("The report couldn't be written: \(error.localizedDescription)")
            return 1
        }
    }

    // MARK: Options

    private static func parse(_ arguments: [String]) throws -> Options {
        guard arguments.first == "scan" else { throw Mistake(text: "The command must start with scan.") }
        var options = Options()
        var rest = arguments.dropFirst()
        func value(for option: String) throws -> String {
            guard let value = rest.popFirst() else { throw Mistake(text: "\(option) needs a value.") }
            return value
        }
        while let next = rest.popFirst() {
            switch next {
            case "--output":
                let path = try value(for: next)
                options.output = URL(fileURLWithPath: (path as NSString).expandingTildeInPath)
            case "--format":
                let name = try value(for: next).lowercased()
                guard let format = format(name) else { throw Mistake(text: "There is no format \(name).") }
                options.format = format
            case "--levels":
                let text = try value(for: next)
                guard let levels = Int(text), levels >= 0 else { throw Mistake(text: "\(text) is not a number of levels.") }
                options.levels = levels
            case "--minimum-size":
                let text = try value(for: next)
                guard let size = bytes(text) else { throw Mistake(text: "\(text) is not a size. Use a form such as 10MB.") }
                options.minimumSize = size
            case "--replace": options.replaces = true
            case "--remember": options.remembers = true
            case _ where next.hasPrefix("-"): throw Mistake(text: "There is no option \(next).")
            default:
                guard options.folder.isEmpty else { throw Mistake(text: "Name one folder only.") }
                options.folder = next
            }
        }
        guard !options.folder.isEmpty else { throw Mistake(text: "Name the folder to scan.") }
        if options.format == nil, let output = options.output { options.format = format(output.pathExtension.lowercased()) }
        if options.output == nil, case .report(.pdf)? = options.format { throw Mistake(text: "A PDF needs --output.") }
        return options
    }

    private static func format(_ name: String) -> Format? {
        if name == "text" || name == "txt" { return .text }
        return Report.Format.allCases.first { $0.fileExtension == name }.map { .report($0) }
    }

    /// Reads a size such as 500, 20KB, or 1.5 GB.
    nonisolated static func bytes(_ text: String) -> Int64? {
        let units: [(String, Double)] = [("TB", 1e12), ("GB", 1e9), ("MB", 1e6), ("KB", 1e3), ("B", 1)]
        let text = text.uppercased()
        let unit = units.first { text.hasSuffix($0.0) }
        let number = text.dropLast(unit?.0.count ?? 0).trimmingCharacters(in: .whitespaces)
        guard let value = Double(number), value.isFinite, value >= 0, value * (unit?.1 ?? 1) < 1e18 else { return nil }
        return Int64(value * (unit?.1 ?? 1))
    }
}

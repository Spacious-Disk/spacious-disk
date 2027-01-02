import Foundation
import Testing
@testable import Spacious

@MainActor @Suite("Command line") struct CommandLineTests {
    private func run(_ arguments: [String], store: ScanStore? = nil) async -> (code: Int32, out: String, err: String) {
        var out = Data(), err = ""
        let code = await CommandLineTool(store: store, write: { out.append($0) }, complain: { err += $0 + "\n" }).run(arguments)
        return (code, String(decoding: out, as: UTF8.self), err)
    }
    private func sample() throws -> TempFolder {
        let temp = try TempFolder()
        try temp.file("films/a.mov", kilobytes: 3_000)
        try temp.file("films/deep/b.mov", kilobytes: 2_000)
        try temp.file("note.txt", kilobytes: 8)
        return temp
    }

    @Test("Only a command starts the command line") func start() {
        #expect(CommandLineTool.isCommand(["app", "scan", "/"]))
        #expect(CommandLineTool.isCommand(["app", "--help"]))
        #expect(CommandLineTool.isCommand(["app", "--version"]))
        #expect(!CommandLineTool.isCommand(["app"]))
        #expect(!CommandLineTool.isCommand(["app", "-NSDocumentRevisionsDebugMode", "YES"]))
        #expect(!CommandLineTool.isCommand(["app", "-psn_0_12345"]))
    }

    @Test("A scan prints text by default, and CSV on request") func print() async throws {
        let temp = try sample()
        let text = await run(["scan", temp.url.path])
        #expect(text.code == 0)
        #expect(text.out.contains("films") && text.out.contains("a.mov"))
        let csv = await run(["scan", temp.url.path, "--format", "csv", "--levels", "1", "--minimum-size", "1MB"])
        #expect(csv.code == 0)
        #expect(csv.out.unicodeScalars.first == "P", "A script reads this, so it starts with the first name")
        #expect(csv.out.contains("/films,Folder,1,5120000,"))
        #expect(!csv.out.contains("a.mov") && !csv.out.contains("note.txt"))
    }

    @Test("The name of the file sets the format, and a file that exists stays") func output() async throws {
        let temp = try sample(), target = try TempFolder()
        let file = target.url.appendingPathComponent("report.html")
        #expect(await run(["scan", temp.url.path, "--output", file.path]).code == 0)
        #expect(try String(contentsOf: file, encoding: .utf8).hasPrefix("<!doctype html>"))
        try Data("mine".utf8).write(to: file)
        let second = await run(["scan", temp.url.path, "--output", file.path])
        #expect(second.code == 1 && second.err.contains("--replace"))
        #expect(try String(contentsOf: file, encoding: .utf8) == "mine")
        #expect(await run(["scan", temp.url.path, "--output", file.path, "--replace"]).code == 0)
        #expect(try String(contentsOf: file, encoding: .utf8) != "mine")
    }

    private final class Token {}
    /// The program that `swift test` builds beside the tests.
    nonisolated private static let program = Bundle(for: Token.self).bundleURL.deletingLastPathComponent().appendingPathComponent("Spacious")

    /// The test process has a run loop, so only the program itself shows if a PDF needs one.
    @Test("The program writes a PDF and ends", .enabled(if: FileManager.default.isExecutableFile(atPath: program.path)),
          .timeLimit(.minutes(1))) func program() async throws {
        let temp = try sample(), target = try TempFolder()
        let file = target.url.appendingPathComponent("report.pdf")
        let process = Process()
        process.executableURL = Self.program
        process.arguments = ["scan", temp.url.path, "--output", file.path]
        try process.run()
        let limit = Date.now.addingTimeInterval(40)
        while process.isRunning, Date.now < limit { try await Task.sleep(for: .milliseconds(50)) }
        let ended = !process.isRunning
        if !ended { process.terminate() }
        #expect(ended)
        if ended { #expect(process.terminationStatus == 0) }
        #expect(try Data(contentsOf: file).starts(with: Data("%PDF".utf8)))
    }

    @Test("A mistake gives a message and an exit code", arguments: [
        ["scan"], ["scan", "/", "--levels", "none"], ["scan", "/", "--nope"], ["scan", "/", "--format"],
        ["scan", "/", "--format", "xls"], ["scan", "/", "/tmp"], ["scan", "/", "--minimum-size", "big"], ["scan", "/", "--format", "pdf"], ["dance"],
    ]) func usage(arguments: [String]) async {
        let result = await run(arguments)
        #expect(result.code == 2)
        #expect(!result.err.isEmpty && result.out.isEmpty)
    }

    @Test("A folder that isn't there fails") func missing() async throws {
        let temp = try TempFolder()
        let result = await run(["scan", temp.url.appendingPathComponent("none").path])
        #expect(result.code == 1 && result.err.contains("none"))
    }

    @Test("With --remember, the scan joins the history") func remember() async throws {
        let temp = try sample(), home = try TempFolder()
        let store = ScanStore(folder: home.url.appendingPathComponent("Scans"))
        #expect(await run(["scan", temp.url.path], store: store).code == 0)
        #expect(store.history(of: temp.url.path).isEmpty)
        #expect(await run(["scan", temp.url.path, "--remember"], store: store).code == 0)
        #expect(store.history(of: temp.url.path).count == 1)
        #expect(store.load(temp.url.path) != nil)
    }

    @Test("Sizes read like the app writes them") func sizes() {
        #expect(CommandLineTool.bytes("10MB") == 10_000_000)
        #expect(CommandLineTool.bytes("1.5 gb") == 1_500_000_000)
        #expect(CommandLineTool.bytes("500") == 500)
        #expect(CommandLineTool.bytes("20kB") == 20_000)
        #expect(CommandLineTool.bytes("-1") == nil && CommandLineTool.bytes("nan") == nil && CommandLineTool.bytes("1e99") == nil)
    }
}

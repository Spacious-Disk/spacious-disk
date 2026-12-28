import Foundation

/// A folder in the system temporary directory that lives as long as one test.
/// Every test builds its own, so no test reads or changes the user's files.
final class TempFolder {
    let url: URL

    init() throws {
        url = FileManager.default.temporaryDirectory
            .appendingPathComponent("spacious-tests-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
    }

    deinit { try? FileManager.default.removeItem(at: url) }

    @discardableResult
    func file(_ path: String, kilobytes: Int = 4) throws -> URL {
        let target = url.appendingPathComponent(path)
        try FileManager.default.createDirectory(at: target.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try Data(repeating: 0xA5, count: kilobytes * 1024).write(to: target)
        return target
    }

    /// Refuses every read of a folder while `body` runs, then opens it again so
    /// that the clean-up can remove it.
    func withLocked<T>(_ paths: [String], _ body: () async throws -> T) async throws -> T {
        let folders = paths.map { url.appendingPathComponent($0).path }
        defer {
            for path in folders {
                try? FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: path)
            }
        }
        for path in folders {
            try FileManager.default.setAttributes([.posixPermissions: 0o000], ofItemAtPath: path)
        }
        return try await body()
    }

    @discardableResult
    func folder(_ path: String) throws -> URL {
        let target = url.appendingPathComponent(path)
        try FileManager.default.createDirectory(at: target, withIntermediateDirectories: true)
        return target
    }
}

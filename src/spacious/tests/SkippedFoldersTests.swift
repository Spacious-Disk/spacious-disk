import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Skipped folders")
struct SkippedFoldersTests {
    private func error(_ code: Int32) -> NSError {
        NSError(domain: NSCocoaErrorDomain, code: NSFileReadNoPermissionError,
                userInfo: [NSUnderlyingErrorKey: NSError(domain: NSPOSIXErrorDomain, code: Int(code))])
    }

    @Test("The results name each folder that the scan skipped")
    func paths() async throws {
        let temp = try TempFolder()
        try temp.file("open/a.bin")
        try temp.file("locked/a.bin")
        try temp.file("deep/one/two/locked/a.bin")
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in })

        try await temp.withLocked(["locked", "deep/one/two/locked"]) {
            model.start()
            while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        }

        #expect(model.skippedFolders == 2)
        let found = Set(model.skippedList.map { $0.path.components(separatedBy: temp.url.lastPathComponent).last })
        #expect(found == ["/locked", "/deep/one/two/locked"])
        let blocked = model.skippedList.filter(\.isPrivacyBlock)
        #expect(blocked.isEmpty, "Closed folders are no privacy block")
    }

    @Test("A privacy block and a closed folder land in different groups")
    func groups() {
        #expect(SkippedFolder(path: "/a", reason: error(EPERM)).isPrivacyBlock)
        #expect(!SkippedFolder(path: "/a", reason: error(EACCES)).isPrivacyBlock)
        #expect(!SkippedFolder(path: "/a", reason: NSError(domain: NSCocoaErrorDomain, code: 1)).isPrivacyBlock)
    }

    @Test("The count covers every folder, and the list stops at its limit")
    func limit() {
        let progress = ScanProgress()
        for i in 0..<(ScanProgress.skippedLimit + 10) {
            progress.recordSkipped(SkippedFolder(path: "/\(i)", reason: error(EACCES)))
        }
        #expect(progress.snapshot.skipped == ScanProgress.skippedLimit + 10)
        #expect(progress.skippedList.count == ScanProgress.skippedLimit)
    }
}

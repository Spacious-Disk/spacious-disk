import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Scan progress")
struct ProgressTests {
    private func finish(_ model: ScanModel) async throws {
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
    }

    @Test("A first disk scan expects Used without the macOS volumes")
    func disk() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin", kilobytes: 64)
        let disk = VolumeInfo(name: "Test", total: 1_000_000, available: 400_000, systemVolumes: 100_000)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in disk })
        #expect(model.expectedBytes == nil)
        model.start()
        #expect(model.expectedBytes == 500_000)
        #expect(model.progress == 0)
        try await finish(model)
        #expect(model.progress == 1, "The ring ends full while the screen fades out")
    }

    @Test("A rescan expects what the scan before it found")
    func rescan() async throws {
        let temp = try TempFolder()
        try temp.file("one.bin", kilobytes: 64)
        let disk = VolumeInfo(name: "Test", total: 1_000_000_000, available: 0)
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in }, readDisk: { _ in disk })
        model.start()
        try await finish(model)
        let found = try #require(model.root?.children.first { $0.name == "one.bin" }).size
        model.start()
        #expect(model.expectedBytes == found, "The unidentified space is no part of a scan")
        model.cancel()
        #expect(model.progress == nil, "A stop shows no full ring")
    }

    @Test("A first folder scan has no percentage")
    func folder() throws {
        let model = ScanModel(location: .custom(try TempFolder().url), moveItem: { _ in })
        model.start()
        #expect(model.expectedBytes == nil)
        #expect(model.progress == nil)
        model.cancel()
    }

    @Test("The share stays between 0 and 99 percent",
          arguments: [(0, 100, 0.0), (50, 100, 0.5), (100, 100, 0.99), (500, 100, 0.99)] as [(Int64, Int64, Double)])
    func share(found: Int64, expected: Int64, share: Double) {
        #expect(ScanModel.share(of: found, expected: expected) == share)
    }

    @Test("A total of zero gives no percentage")
    func noTotal() {
        #expect(ScanModel.share(of: 10, expected: 0) == nil)
        #expect(ScanModel.share(of: 10, expected: nil) == nil)
    }
}

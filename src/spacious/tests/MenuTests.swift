import Foundation
import Testing
@testable import Spacious

@MainActor
@Suite("Menu commands")
struct MenuTests {
    private func model(_ temp: TempFolder) -> ScanModel {
        ScanModel(location: .custom(temp.url), moveItem: { _ in })
    }

    private func finish(_ model: ScanModel) async throws {
        while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
    }

    @Test("With no window, every command is off")
    func noWindow() {
        let state = MenuState(model: nil)
        #expect(state.scanTitle == "Scan")
        #expect(!state.canScan && !state.canStop && !state.canSwitchView && !state.canGoUp)
    }

    @Test("Before a scan, only the scan is on")
    func idle() throws {
        let state = MenuState(model: model(try TempFolder()))
        #expect(state.scanTitle == "Scan")
        #expect(state.canScan && !state.canStop && !state.canSwitchView && !state.canGoUp)
    }

    @Test("During a scan, only the stop is on")
    func scanning() throws {
        let model = model(try TempFolder())
        model.start()
        let state = MenuState(model: model)
        #expect(!state.canScan && state.canStop && !state.canSwitchView && !state.canGoUp)
        model.cancel()
    }

    @Test("With results, the views are on, and a folder below the top can go up")
    func results() async throws {
        let temp = try TempFolder()
        try temp.file("folder/file.bin")
        let model = model(temp)
        model.start()
        try await finish(model)
        #expect(MenuState(model: model).scanTitle == "Rescan")
        #expect(MenuState(model: model).canSwitchView)
        #expect(!MenuState(model: model).canGoUp)

        model.open(try #require(model.root?.children.first))
        #expect(MenuState(model: model).canGoUp)

        // Only the Folders view shows a current folder.
        model.mode = .files
        #expect(!MenuState(model: model).canGoUp)
    }
}

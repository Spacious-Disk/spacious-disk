import AppKit
import SwiftUI
import Testing
@testable import Spacious

@MainActor
@Suite("Results layout")
struct LayoutTests {
    /// The smallest window, without its title bar.
    static let small = CGSize(width: 900, height: 600)

    /// The split view asks the detail view for its smallest size, as in ContentView.
    private struct Window: View {
        let model: ScanModel
        var body: some View {
            NavigationSplitView { Text("Sidebar") } detail: { DetailView(model: model) }
        }
    }

    private func scrollViews(in view: NSView) -> [NSScrollView] {
        view.subviews.flatMap { sub in
            ((sub as? NSScrollView).map { [$0] } ?? []) + scrollViews(in: sub)
        }
    }

    private func host(_ model: ScanModel) -> NSView {
        let host = NSHostingView(rootView: Window(model: model))
        host.sizingOptions = []
        host.frame = CGRect(origin: .zero, size: Self.small)
        host.layoutSubtreeIfNeeded()
        return host
    }

    private func finished(_ temp: TempFolder) async throws -> ScanModel {
        for i in 0..<60 { try temp.file("folder\(i)/a.bin") }
        try temp.file("locked/a.bin")
        let model = ScanModel(location: .custom(temp.url), moveItem: { _ in })
        try await temp.withLocked(["locked"]) {
            model.start()
            while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        }
        try #require(model.skippedFolders == 1)
        return model
    }

    @Test("After a scan that skips folders, each list stays inside a small window",
          arguments: ResultsMode.allCases)
    func listsFit(mode: ResultsMode) async throws {
        let temp = try TempFolder()
        let model = try await finished(temp)
        model.mode = mode
        // The changes need a scan to compare with.
        if mode == .changes {
            model.start()
            while model.isScanning { try await Task.sleep(for: .milliseconds(5)) }
        }
        // The duplicates have a list only after a search.
        let copies = (0..<60).map { Duplicates.Copy(url: temp.url.appendingPathComponent("copy\($0)"), modified: .now, ownBytes: 4_096) }
        model.duplicates.show([Duplicates.Group(id: "a", size: 4_096, copies: copies)])
        let host = host(model)
        let views = scrollViews(in: host)

        #expect(!views.isEmpty)
        for view in views {
            let frame = view.convert(view.bounds, to: host)
            #expect(host.bounds.insetBy(dx: -1, dy: -1).contains(frame), "\(frame)")
        }
    }

    @Test("The details stay inside a small window")
    func detailsFit() async throws {
        let temp = try TempFolder()
        let model = try await finished(temp)
        let root = try #require(model.root)
        let host = NSHostingView(rootView: FolderBrowser(model: model, folder: root, style: .details, requestTrash: { _ in }))
        host.sizingOptions = []
        host.frame = CGRect(origin: .zero, size: Self.small)
        host.layoutSubtreeIfNeeded()
        let views = scrollViews(in: host)
        #expect(!views.isEmpty)
        for view in views {
            #expect(host.bounds.insetBy(dx: -1, dy: -1).contains(view.convert(view.bounds, to: host)))
        }
    }

    @Test("The detail view never sets the height of the window")
    func noMinimumHeight() async throws {
        let temp = try TempFolder()
        let controller = NSHostingController(rootView: DetailView(model: try await finished(temp)))
        #expect(controller.sizeThatFits(in: .zero).height <= Self.small.height)
    }
}

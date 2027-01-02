import SwiftUI
import AppKit
import Combine

struct ContentView: View {
    @State private var store = SessionStore { ScanModel(location: $0, store: .standard) }
    @State private var selection: Location? = .first
    @State private var disks = Disks.external()
    @State private var customLocations: [Location] = []
    @State private var model: ScanModel?
    @State private var alert = SpaceAlert()

    var body: some View {
        NavigationSplitView {
            SidebarView(selection: $selection,
                        disks: disks,
                        customLocations: customLocations,
                        chooseFolder: chooseFolder)
                .navigationSplitViewColumnWidth(min: 200, ideal: 230, max: 300)
        } detail: {
            ZStack {
                Backdrop()
                VStack(spacing: 0) {
                    SpaceNotice(alert: alert, selected: selection) { selection = $0 }
                    if let model {
                        DetailView(model: model)
                            .id(model.location)
                            .transition(.opacity.combined(with: .scale(scale: 0.985)))
                    }
                }
            }
            .animation(.smooth(duration: 0.3), value: model?.location)
        }
        .tint(Palette.accent)
        .menuState(model: model, chooseFolder: chooseFolder)
        .modifier(SpaceWatch(alert: alert, disks: disks))
        .onReceive(diskChanges) { _ in updateDisks() }
        .onChange(of: selection, initial: true) { _, location in
            model = location.map { store.session(for: $0) }
        }
        .toolbar {
            if let model {
                ToolbarItemGroup(placement: .primaryAction) {
                    if model.isScanning {
                        Button("Stop", systemImage: "stop.fill") { model.cancel() }
                            .help("Stop the scan (⌘.)")
                    } else {
                        Button("Export…", systemImage: "square.and.arrow.up") { model.isExporting = true }
                            .help("Save a report as CSV, HTML, or PDF (⌘E)")
                            .disabled(model.phase != .finished)
                        Button(MenuState(model: model).scanTitle,
                               systemImage: "arrow.clockwise") { model.start() }
                            .help("Scan \(model.location.title) (⌘R)")
                    }
                }
            }
        }
    }

    private var diskChanges: some Publisher<Notification, Never> {
        let center = NSWorkspace.shared.notificationCenter
        return center.publisher(for: NSWorkspace.didMountNotification)
            .merge(with: center.publisher(for: NSWorkspace.didUnmountNotification),
                   center.publisher(for: NSWorkspace.didRenameVolumeNotification))
            .receive(on: DispatchQueue.main)
    }

    private func updateDisks() {
        let now = Disks.external()
        for gone in disks where !now.contains(gone) {
            store.forget(gone)
            if selection == gone { selection = .first }
        }
        withAnimation(.smooth) { disks = now }
    }

    private func chooseFolder() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.prompt = "Scan"
        panel.message = "Choose a folder or disk to analyse"
        guard panel.runModal() == .OK, let url = panel.url else { return }
        let location = Disks.location(for: url, in: disks)
        if location != .startupDisk, !disks.contains(location), !customLocations.contains(location) {
            withAnimation(.smooth) { customLocations.append(location) }
        }
        selection = location
        store.session(for: location).start()
    }
}

struct DetailView: View {
    @Bindable var model: ScanModel

    var body: some View {
        Group {
            switch model.phase {
            case .idle:
                WelcomeView(location: model.location) { model.start() }
                    .transition(.opacity)
            case .scanning:
                ScanningView(model: model)
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))
            case .finished:
                ResultsView(model: model)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            case .failed(let message):
                ContentUnavailableView("Scan Failed", systemImage: "exclamationmark.triangle",
                                       description: Text(message))
            }
        }
        // A split view grows to the smallest height that its content asks for. Text that
        // wraps asks for a huge one at a width of zero, so accept any height (ADR-0016).
        .frame(maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .top)
        .sheet(isPresented: $model.isExporting) { ExportSheet(model: model) }
        .navigationTitle(model.location.title)
        .navigationSubtitle(subtitle)
    }

    private var subtitle: String {
        switch model.phase {
        case .finished:
            guard let root = model.root else { return "" }
            let date = model.isRestored
                ? model.scannedAt?.formatted(date: .abbreviated, time: .shortened) : nil
            if let source = model.source {
                return "\(root.size.bytes) · \(root.itemCount.formatted()) items · from the scan of \(source.title)"
                    + (date.map { " on \($0)" } ?? "")
            }
            if let date { return "\(root.size.bytes) · \(root.itemCount.formatted()) items · scanned on \(date)" }
            return "\(root.size.bytes) · \(root.itemCount.formatted()) items · scanned in \(model.duration.formatted(.number.precision(.fractionLength(1))))s"
        case .scanning: return "Scanning…"
        default: return model.location.url.path
        }
    }
}

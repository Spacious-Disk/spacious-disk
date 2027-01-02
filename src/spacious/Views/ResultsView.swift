import SwiftUI

struct ResultsView: View {
    @Bindable var model: ScanModel
    @AppStorage(SettingsKey.confirmTrash) private var confirmTrash = true
    @AppStorage(SettingsKey.folderStyle) private var folderStyle: FolderStyle = .list
    @State private var pendingTrash: [(url: URL, size: Int64)] = []
    @State private var showTrashConfirm = false
    @State private var trashErrors: [String] = []

    var body: some View {
        VStack(spacing: 14) {
            modePicker

            SkippedFoldersNotice(count: model.skippedFolders, folders: model.skippedList,
                                 hasUnknown: model.root?.children.contains(where: \.isUnknown) ?? false,
                                 reveal: { model.reveal([$0]) })
            ExclusionsNotice(count: model.excluded,
                             hasUnknown: model.root?.children.contains(where: \.isUnknown) ?? false)
            if TrashNotice.isVisible(model) {
                TrashNotice(model: model).transition(.opacity)
            }

            Group {
                switch model.mode {
                case .folders:
                    if let current = model.current {
                        FolderBrowser(model: model, folder: current, style: folderStyle, requestTrash: requestTrash)
                            .id(current.id)
                            .transition(.asymmetric(insertion: .push(from: model.forward ? .trailing : .leading),
                                                    removal: .opacity))
                    }
                case .files:
                    LargestFilesView(model: model, requestTrash: requestTrash)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                case .statistics:
                    StatisticsView(model: model)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                case .search:
                    SearchView(model: model, requestTrash: requestTrash)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                case .duplicates:
                    DuplicatesView(model: model, requestTrash: requestTrash)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                case .changes:
                    ChangesView(model: model, requestTrash: requestTrash)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                case .suggestions:
                    SuggestionsView(model: model, requestTrash: requestTrash)
                        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                                removal: .opacity))
                }
            }
        }
        .padding(18)
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            Task { await model.refreshTrash() }
        }
        .confirmationDialog(trashTitle, isPresented: $showTrashConfirm) {
            Button("Move to Trash", role: .destructive) { performTrash() }
            Button("Cancel", role: .cancel) { pendingTrash = [] }
        } message: {
            Text("The space becomes available when you empty the Trash. Until then, you can restore the items.")
        }
        .alert("Some items couldn't be moved", isPresented: Binding(
            get: { !trashErrors.isEmpty }, set: { if !$0 { trashErrors = [] } })) {
            Button("OK") { trashErrors = [] }
        } message: {
            Text(trashErrors.joined(separator: "\n"))
        }
    }

    /// A narrow window has no room for every segment, so it gets a menu.
    private var modePicker: some View {
        let picker = Picker("View", selection: $model.mode.animation(.smooth)) {
            ForEach(ResultsMode.allCases) { Text($0.rawValue).tag($0) }
        }
        .labelsHidden()
        return ViewThatFits(in: .horizontal) {
            picker.pickerStyle(.segmented).frame(width: CGFloat(ResultsMode.allCases.count) * 108)
            picker.pickerStyle(.menu).fixedSize()
        }
        .frame(maxWidth: .infinity)
    }

    private var trashTitle: String {
        let total = pendingTrash.reduce(Int64(0)) { $0 + $1.size }
        let label = pendingTrash.count == 1 ? "“\(pendingTrash[0].url.lastPathComponent)”"
                                            : "\(pendingTrash.count) items"
        return "Move \(label) (about \(total.bytes)) to the Trash?"
    }

    private func requestTrash(_ items: [(url: URL, size: Int64)]) {
        guard !items.isEmpty else { return }
        pendingTrash = items
        if confirmTrash { showTrashConfirm = true } else { performTrash() }
    }

    private func performTrash() {
        // The check of a duplicate needs its selection, so a request without one is out of date.
        if model.mode == .duplicates { pendingTrash.removeAll { !model.duplicates.selection.contains($0.url.path) } }
        trashErrors = model.moveToTrash(pendingTrash)
        pendingTrash = []
    }
}

// MARK: - Folder browser (chart + ranked list)

struct FolderBrowser: View {
    let model: ScanModel
    let folder: FileNode
    var style = FolderStyle.list
    let requestTrash: ([(url: URL, size: Int64)]) -> Void
    @State private var selection = Set<FileNode.ID>()
    /// The item under the pointer, as a path or as `ChartSlices.otherID`.
    @State private var hovered: String?
    @State private var preview: URL?
    /// The growth of each item since the scan before this one.
    @State private var changes: [FileNode.ID: Int64] = [:]

    var body: some View {
        VStack(spacing: 14) {
            Breadcrumbs(model: model, folder: folder)

            switch style {
            case .treemap:
                TreemapView(model: model, folder: folder, requestTrash: requestTrash)
                    .transition(.opacity)
            case .details:
                DetailsView(model: model, folder: folder, requestTrash: requestTrash)
                    .transition(.opacity)
            case .list:
                // Without room for both, the list matters more than the chart.
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 14) {
                        // In a short window, the chart card scrolls.
                        ViewThatFits(in: .vertical) {
                            chart
                            ScrollView { chart }
                                .frame(width: 356)
                        }
                        .glassCard()

                        list
                            .frame(minWidth: 310, idealWidth: 310, maxWidth: .infinity)
                            .glassCard()
                    }
                    list
                        .glassCard()
                }
                .transition(.opacity)
            }
        }
        .onChange(of: folder.size, initial: true) { changes = model.changes(in: folder) }
        .onChange(of: model.previous?.date) { changes = model.changes(in: folder) }
    }

    private var chart: some View {
        UsageChart(folder: folder, selected: selectedPath, hovered: $hovered) { node in
            selection = [node.id]
        } activate: { node in
            if node.canOpen { model.open(node) } else { selection = [node.id] }
        }
        .frame(width: 320)
        .padding(18)
    }

    private var selectedPath: String? {
        guard selection.count == 1 else { return nil }
        return folder.children.first { $0.id == selection.first }?.url.path
    }

    private var list: some View {
        List(selection: $selection) {
            ForEach(Array(folder.children.enumerated()), id: \.element.id) { index, node in
                ItemRow(node: node, total: folder.size, rank: index, isHovered: hovered == node.url.path,
                        change: changes[node.id], previousDate: model.previous?.date)
                    .onHover { inside in
                        let path = node.url.path
                        if inside { hovered = path } else if hovered == path { hovered = nil }
                    }
                    .tag(node.id)
            }
        }
        .contextMenu(forSelectionType: FileNode.ID.self) { ids in
            let picked = nodes(for: ids)
            if picked.count == 1, let node = picked.first, node.canOpen {
                Button("Open", systemImage: "arrow.right.circle") { model.open(node) }
            }
            if !picked.isEmpty {
                Button("Quick Look", systemImage: "eye") {
                    selection = ids
                    preview = picked.first?.url
                }
                Button("Show in Finder", systemImage: "folder") { model.reveal(picked.map(\.url)) }
                if picked.count == 1, let node = picked.first, node.isDirectory { LeaveOutButton(node: node) }
                Divider()
                Button("Move to Trash", systemImage: "trash", role: .destructive) {
                    requestTrash(picked.map { (url: $0.url, size: $0.size) })
                }
            }
        } primaryAction: { ids in
            if let node = nodes(for: ids).first {
                if node.canOpen { model.open(node) } else { model.reveal([node.url]) }
            }
        }
        .onDeleteCommand(perform: trashSelection)
        .menuTrash(isOn: !nodes(for: selection).isEmpty, perform: trashSelection)
        .quickLook($preview, items: nodes(for: selection).map(\.url))
        .listStyle(.inset)
        .scrollContentBackground(.hidden)
        .alternatingRowBackgrounds(.disabled)
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            if folder.children.isEmpty {
                ContentUnavailableView("Empty Folder", systemImage: "folder")
            }
        }
    }

    private func trashSelection() {
        requestTrash(nodes(for: selection).map { (url: $0.url, size: $0.size) })
    }

    private func nodes(for ids: Set<FileNode.ID>) -> [FileNode] {
        folder.children.filter { ids.contains($0.id) && $0.isItem }
    }
}

struct Breadcrumbs: View {
    let model: ScanModel
    let folder: FileNode
    @AppStorage(SettingsKey.folderStyle) private var folderStyle: FolderStyle = .list

    private var isTop: Bool { folder.id == model.root?.id }
    private var isDisk: Bool { model.disk != nil && isTop }

    var body: some View {
        let lineage = model.lineage(of: folder)
        HStack(spacing: 10) {
            Button { model.goUp() } label: {
                Image(systemName: "chevron.left")
            }
            .disabled(isTop)
            .help("Enclosing folder (⌘↑)")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(lineage) { node in
                        if node.id != lineage.first?.id {
                            Image(systemName: "chevron.compact.right").foregroundStyle(.tertiary)
                        }
                        Button(node.name) { if node.id != folder.id { model.open(node) } }
                            .buttonStyle(.plain)
                            .font(node.id == folder.id ? .headline : .body)
                            .foregroundStyle(node.id == folder.id ? .primary : .secondary)
                    }
                }
            }

            Spacer(minLength: 12)

            Picker("Style", selection: $folderStyle.animation(.smooth)) {
                Label("List and Chart", systemImage: "list.bullet").tag(FolderStyle.list)
                Label("Treemap", systemImage: "rectangle.split.3x3").tag(FolderStyle.treemap)
                Label("Details", systemImage: "list.bullet.indent").tag(FolderStyle.details)
            }
            .pickerStyle(.segmented)
            .labelStyle(.iconOnly)
            .labelsHidden()
            .fixedSize()
            .help("Show the folder as a list, as a treemap (⌘T), or as a tree with details (⌥⌘T)")

            VStack(alignment: .trailing, spacing: 1) {
                Text(isDisk ? "\(folder.size.bytes) used" : folder.size.bytes)
                    .font(.title3.weight(.semibold))
                    .monospacedDigit()
                    .contentTransition(.numericText(value: Double(folder.size)))
                Text(isDisk ? "\((model.disk?.available ?? 0).bytes) available" : "\(folder.itemCount.formatted()) items")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .glassCard(cornerRadius: 14)
    }
}

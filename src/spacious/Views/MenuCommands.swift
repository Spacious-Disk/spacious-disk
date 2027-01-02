import SwiftUI

/// Which commands apply to the front window. The menu shows the others in grey.
@MainActor
struct MenuState {
    let model: ScanModel?

    var scanTitle: String { model?.root == nil ? "Scan" : "Rescan" }
    var canScan: Bool { model.map { !$0.isScanning } ?? false }
    var canStop: Bool { model?.isScanning ?? false }
    var canSwitchView: Bool { model?.phase == .finished }
    var canGoUp: Bool { canSwitchView && model?.mode == .folders && model?.canGoUp == true }
}

/// What the front window shares with the menu bar.
struct WindowActions {
    let model: ScanModel?
    let chooseFolder: () -> Void
}

/// Moves the selected items of the front window to the Trash.
struct TrashAction {
    let perform: () -> Void
}

extension FocusedValues {
    @Entry var windowActions: WindowActions?
    @Entry var trashAction: TrashAction?
}

extension View {
    func menuState(model: ScanModel?, chooseFolder: @escaping () -> Void) -> some View {
        focusedSceneValue(\.windowActions, WindowActions(model: model, chooseFolder: chooseFolder))
    }

    /// Turns on **Move to Trash** in the File menu while something is selected.
    func menuTrash(isOn: Bool, perform: @escaping () -> Void) -> some View {
        focusedSceneValue(\.trashAction, isOn ? TrashAction(perform: perform) : nil)
    }
}

/// The File and View menus. They own every shortcut except those of the system.
/// The items are views, so they follow each change in the front window's model.
struct MenuCommands: Commands {
    var body: some Commands {
        CommandGroup(after: .newItem) { FileMenuItems() }
        CommandGroup(before: .toolbar) { ViewMenuItems() }
    }
}

private struct FileMenuItems: View {
    @FocusedValue(\.windowActions) private var window
    @FocusedValue(\.trashAction) private var trash

    var body: some View {
        let model = window?.model
        let state = MenuState(model: model)

        Button("Scan Folder…") { window?.chooseFolder() }
            .keyboardShortcut("o")
            .disabled(window == nil)
        Button(state.scanTitle) { model?.start() }
            .keyboardShortcut("r")
            .disabled(!state.canScan)
        Button("Stop") { model?.cancel() }
            .keyboardShortcut(".")
            .disabled(!state.canStop)
        Button("Export Report…") { model?.isExporting = true }
            .keyboardShortcut("e")
            .disabled(!state.canSwitchView)
        Divider()
        Button("Move to Trash") { trash?.perform() }
            .keyboardShortcut(.delete)
            .disabled(trash == nil)
        Divider()
    }
}

private struct ViewMenuItems: View {
    @FocusedValue(\.windowActions) private var window
    @AppStorage(SettingsKey.folderStyle) private var folderStyle: FolderStyle = .list

    var body: some View {
        let model = window?.model
        let state = MenuState(model: model)

        ForEach(Array(ResultsMode.allCases.enumerated()), id: \.element) { index, mode in
            Toggle(mode.rawValue, isOn: Binding(
                get: { state.canSwitchView && model?.mode == mode },
                set: { _ in withAnimation(.smooth) { model?.mode = mode } }))
                .keyboardShortcut(KeyEquivalent(Character("\(index + 1)")))
                .disabled(!state.canSwitchView)
        }
        Button("Find…") { withAnimation(.smooth) { model?.mode = .search } }
            .keyboardShortcut("f")
            .disabled(!state.canSwitchView)
        Divider()
        Toggle("Treemap", isOn: Binding(
            get: { folderStyle == .treemap },
            set: { isOn in withAnimation(.smooth) { folderStyle = isOn ? .treemap : .list } }))
            .keyboardShortcut("t")
            .disabled(!state.canSwitchView || model?.mode != .folders)
        Toggle("Details", isOn: Binding(
            get: { folderStyle == .details },
            set: { isOn in withAnimation(.smooth) { folderStyle = isOn ? .details : .list } }))
            .keyboardShortcut("t", modifiers: [.command, .option])
            .disabled(!state.canSwitchView || model?.mode != .folders)
        Button("Enclosing Folder") { model?.goUp() }
            .keyboardShortcut(.upArrow)
            .disabled(!state.canGoUp)
        Divider()
    }
}

import AppKit
import SwiftUI

/// Lists the rules for what a scan leaves out (ADR-0037).
struct ExclusionSettings: View {
    @AppStorage(SettingsKey.exclusions) private var exclusions = ""
    @State private var name = ""

    var body: some View {
        let lines = Exclusions.lines(exclusions)
        Form {
            Section {
                ForEach(lines, id: \.self) { line in
                    HStack {
                        Image(systemName: Exclusions.isPath(line) ? "folder" : "textformat")
                            .foregroundStyle(.secondary)
                            .frame(width: 20)
                        Text(line).lineLimit(1).truncationMode(.middle).help(line)
                        Spacer()
                        Button("Remove", systemImage: "minus.circle") { exclusions = Exclusions.removing(line, from: exclusions) }
                            .labelStyle(.iconOnly)
                            .buttonStyle(.borderless)
                            .help("Scan this again")
                    }
                }
                if lines.isEmpty { Text("A scan covers every folder.").foregroundStyle(.secondary) }
            } header: {
                Text("Leave out of each scan")
            }
            Section {
                HStack {
                    TextField("Name", text: $name, prompt: Text("node_modules or *.tmp"))
                        .onSubmit(add)
                    Button("Add", action: add)
                        .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                Button("Add Folder…", action: addFolder)
            } footer: {
                Text("A name applies in every folder. Use * for any text and ? for any character. Changes apply to the next scan.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .frame(maxHeight: 420)
    }

    private func add() {
        exclusions = Exclusions.adding(name, to: exclusions)
        name = ""
    }

    private func addFolder() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = true
        panel.prompt = "Leave Out"
        guard panel.runModal() == .OK else { return }
        for url in panel.urls { exclusions = Exclusions.adding(url.path, to: exclusions) }
    }
}

/// Says how many items the rules kept out of the results. Shows nothing for a count of 0.
struct ExclusionsNotice: View {
    let count: Int
    /// The unidentified item of a disk scan holds the space of these items.
    let hasUnknown: Bool

    var body: some View {
        if let title = Self.title(for: count) {
            NoticeCard(symbol: "minus.circle", title: title,
                       detail: hasUnknown ? "“No permission or unidentified” includes this space."
                                          : "The totals leave them out.") {
                SettingsLink { Text("Edit Exclusions…") }
            }
        }
    }

    static func title(for count: Int) -> String? {
        switch count {
        case ..<1: nil
        case 1: "The scan left out 1 item"
        default: "The scan left out \(count.formatted()) items"
        }
    }
}

/// Adds a folder to the rules from the menu of a row.
struct LeaveOutButton: View {
    let node: FileNode
    @AppStorage(SettingsKey.exclusions) private var exclusions = ""

    var body: some View {
        Button("Leave Out of Scans", systemImage: "minus.circle") {
            exclusions = Exclusions.adding(node.url.path, to: exclusions)
        }
    }
}

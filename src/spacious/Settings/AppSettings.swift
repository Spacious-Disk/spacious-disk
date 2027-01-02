import SwiftUI
import AppKit

enum SettingsKey {
    static let appearance = "appearance"
    static let includeHidden = "includeHidden"
    static let packagesAsFiles = "packagesAsFiles"
    static let childLimit = "childLimit"
    static let largestFilesLimit = "largestFilesLimit"
    static let confirmTrash = "confirmTrash"
    static let keepResults = "keepResults"
    static let folderStyle = "folderStyle"
    static let exclusions = "exclusions"
    static let lowSpaceLimit = "lowSpaceLimit"
    static let notifyLowSpace = "notifyLowSpace"
}

enum Appearance: String, CaseIterable, Identifiable {
    case system, light, dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: "Automatic"
        case .light: "Light"
        case .dark: "Dark"
        }
    }

    var nsAppearance: NSAppearance? {
        switch self {
        case .system: nil                                  // follow macOS
        case .light: NSAppearance(named: .aqua)
        case .dark: NSAppearance(named: .darkAqua)
        }
    }

    /// Applies app-wide (main window, Settings, menus, alerts) so every
    /// window switches together, exactly like System Settings does.
    @MainActor func apply() {
        NSApp?.appearance = nsAppearance
    }
}

/// Snapshot of the scan-related preferences, passed to the background scanner.
struct ScanOptions: Sendable {
    var includeHidden: Bool
    var packagesAsFiles: Bool
    var childLimit: Int
    var largestFilesLimit: Int
    var exclusions = Exclusions()

    static var current: ScanOptions {
        let d = UserDefaults.standard
        return ScanOptions(
            includeHidden: d.object(forKey: SettingsKey.includeHidden) as? Bool ?? true,
            packagesAsFiles: d.object(forKey: SettingsKey.packagesAsFiles) as? Bool ?? true,
            childLimit: d.object(forKey: SettingsKey.childLimit) as? Int ?? 250,
            largestFilesLimit: d.object(forKey: SettingsKey.largestFilesLimit) as? Int ?? 200,
            exclusions: Exclusions(d.string(forKey: SettingsKey.exclusions) ?? "")
        )
    }
}

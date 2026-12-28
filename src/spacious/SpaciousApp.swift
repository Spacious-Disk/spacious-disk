import SwiftUI
import AppKit

@main
struct SpaciousApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @AppStorage(SettingsKey.appearance) private var appearance: Appearance = .system

    var body: some Scene {
        WindowGroup("Spacious Disk") {
            ContentView()
                .frame(minWidth: 900, minHeight: 600)
                .followsReduceMotion()
                .onChange(of: appearance, initial: true) { _, newValue in
                    newValue.apply()
                }
        }
        .defaultSize(width: 1180, height: 760)
        .windowToolbarStyle(.unified)
        .commands { MenuCommands() }

        Settings {
            SettingsView()
                .followsReduceMotion()
        }
    }
}

/// Needed when running as a Swift Package executable so the app behaves like a
/// normal foreground Mac app (Dock icon, menu bar, key window).
final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate()
        let stored = UserDefaults.standard.string(forKey: SettingsKey.appearance)
        (Appearance(rawValue: stored ?? "") ?? .system).apply()
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}

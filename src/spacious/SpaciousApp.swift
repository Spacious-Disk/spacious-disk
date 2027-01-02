import SwiftUI
import AppKit

/// Starts the command line or the app (ADR-0038).
@main
enum Launch {
    static func main() {
        guard CommandLineTool.isCommand(CommandLine.arguments) else { return SpaciousApp.main() }
        Task { @MainActor in exit(await CommandLineTool().run(Array(CommandLine.arguments.dropFirst()))) }
        // SwiftUI draws the pages of a PDF and needs a run loop. With dispatchMain(), it waits for ever.
        RunLoop.main.run()
    }
}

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

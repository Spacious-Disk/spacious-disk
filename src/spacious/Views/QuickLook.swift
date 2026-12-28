import SwiftUI
import QuickLook

/// Decides which item the Quick Look panel shows. A nil item closes the panel.
enum QuickLook {
    /// The spacebar opens the first item, or closes an open panel.
    static func toggled(_ current: URL?, items: [URL]) -> URL? {
        current == nil ? items.first : nil
    }

    /// An open panel keeps its item while that item stays selected. Otherwise it
    /// moves to the first item, as Finder does.
    static func followed(_ current: URL?, items: [URL]) -> URL? {
        guard let current else { return nil }
        return items.contains(current) ? current : items.first
    }
}

extension View {
    /// Previews `items` in the Quick Look panel when the user presses the spacebar.
    func quickLook(_ current: Binding<URL?>, items: [URL]) -> some View {
        onKeyPress(.space) {
            guard current.wrappedValue != nil || !items.isEmpty else { return .ignored }
            current.wrappedValue = QuickLook.toggled(current.wrappedValue, items: items)
            return .handled
        }
        .onChange(of: items) { _, new in
            current.wrappedValue = QuickLook.followed(current.wrappedValue, items: new)
        }
        .quickLookPreview(current, in: items)
    }
}

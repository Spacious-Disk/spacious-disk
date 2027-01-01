import SwiftUI
import AppKit

/// A deliberately muted palette: desaturated hues that sit comfortably next to
/// macOS system chrome in both appearances. Dark variants are lifted in
/// lightness so contrast stays even.
enum Palette {
    static let segments: [Color] = [
        .adaptive(light: 0x5B7DB1, dark: 0x86A5DA), // slate blue
        .adaptive(light: 0x6F9E87, dark: 0x8FC2A8), // sage
        .adaptive(light: 0xC27C8E, dark: 0xE09CAE), // dusty rose
        .adaptive(light: 0xC9A15B, dark: 0xE2BF7E), // sand
        .adaptive(light: 0x8C7BB8, dark: 0xAE9FDB), // lavender
        .adaptive(light: 0x4E9AA6, dark: 0x72BCC7), // teal
        .adaptive(light: 0xC47B5A, dark: 0xE09A7C), // terracotta
        .adaptive(light: 0x8E9B5A, dark: 0xB0BC7C), // olive
    ]

    static let other = Color.adaptive(light: 0xA9ADB5, dark: 0x6B7079)
    static let unknown = Color.adaptive(light: 0x7C818B, dark: 0x9AA0AB)
    static let systemVolumes = Color.adaptive(light: 0x566273, dark: 0xB9C3D3)
    static let accent = Color.adaptive(light: 0x4F8A8B, dark: 0x7DBFC0)

    static let backdropTop = Color.adaptive(light: 0xF6F7F9, dark: 0x1C1E22)
    static let backdropBottom = Color.adaptive(light: 0xECEFF3, dark: 0x16181B)

    static func color(at index: Int) -> Color {
        segments[index % segments.count]
    }

    /// Colour keyed to a stable string so an item keeps its colour while the
    /// user drills in and out.
    static func color(for key: String) -> Color {
        var hash: UInt64 = 5381
        for byte in key.utf8 { hash = (hash &* 33) &+ UInt64(byte) }
        return segments[Int(hash % UInt64(segments.count))]
    }
}

struct Backdrop: View {
    var body: some View {
        LinearGradient(colors: [Palette.backdropTop, Palette.backdropBottom],
                       startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}

extension Color {
    static func adaptive(light: UInt32, dark: UInt32) -> Color {
        Color(nsColor: NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
                ? NSColor(hex: dark) : NSColor(hex: light)
        })
    }
}

extension NSColor {
    convenience init(hex: UInt32) {
        self.init(srgbRed: CGFloat((hex >> 16) & 0xFF) / 255,
                  green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255,
                  alpha: 1)
    }
}

// MARK: - Liquid Glass with graceful fallback

extension View {
    /// Liquid Glass on macOS 26 Tahoe; regular material on macOS 15.
    @ViewBuilder
    func glassCard(cornerRadius: CGFloat = 18) -> some View {
        if #available(macOS 26.0, *) {
            self.glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
        } else {
            self.background(.regularMaterial, in: .rect(cornerRadius: cornerRadius))
                .overlay(RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(.white.opacity(0.08)))
        }
    }

    @ViewBuilder
    func prominentButton() -> some View {
        if #available(macOS 26.0, *) {
            self.buttonStyle(.glassProminent)
        } else {
            self.buttonStyle(.borderedProminent)
        }
    }
}

extension Int64 {
    var bytes: String { formatted(.byteCount(style: .file)) }
}

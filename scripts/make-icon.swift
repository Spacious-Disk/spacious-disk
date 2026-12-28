#!/usr/bin/env swift
// Draws the app icon in every size that macOS asks for, and writes the asset
// catalogue. Run it from the repository root: swift scripts/make-icon.swift
import AppKit

let folder = URL(fileURLWithPath: "src/spacious/App/Assets.xcassets")
let iconSet = folder.appendingPathComponent("AppIcon.appiconset")

func colour(_ hex: UInt32) -> CGColor {
    CGColor(srgbRed: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255, alpha: 1)
}

/// The shares of the ring, in the dark-mode colours of Palette.swift.
let slices: [(share: CGFloat, hex: UInt32)] = [
    (0.38, 0x86A5DA), (0.24, 0x8FC2A8), (0.17, 0xE2BF7E), (0.12, 0xE09CAE), (0.09, 0xAE9FDB),
]

/// Draws on a 1024-point canvas. The rounded square follows Apple's icon grid.
func draw(in context: CGContext) {
    let space = CGColorSpace(name: CGColorSpace.sRGB)!
    let body = CGRect(x: 100, y: 100, width: 824, height: 824)
    let shape = CGPath(roundedRect: body, cornerWidth: 185, cornerHeight: 185, transform: nil)

    context.saveGState()
    context.setShadow(offset: CGSize(width: 0, height: -10), blur: 24,
                      color: CGColor(srgbRed: 0, green: 0, blue: 0, alpha: 0.3))
    context.addPath(shape)
    context.setFillColor(colour(0x234A50))
    context.fillPath()
    context.restoreGState()

    context.saveGState()
    context.addPath(shape)
    context.clip()
    let gradient = CGGradient(colorsSpace: space, colors: [colour(0x3D7579), colour(0x1D3B42)] as CFArray,
                              locations: [0, 1])!
    context.drawLinearGradient(gradient, start: CGPoint(x: 512, y: 924), end: CGPoint(x: 512, y: 100), options: [])
    context.restoreGState()

    let centre = CGPoint(x: 512, y: 512)
    let gap: CGFloat = 0.05
    var angle = CGFloat.pi / 2
    for (index, slice) in slices.enumerated() {
        let sweep = slice.share * 2 * .pi
        // The largest slice stands out, as the selected one does in the app.
        let radius: CGFloat = index == 0 ? 246 : 232
        context.setLineWidth(index == 0 ? 146 : 118)
        context.setStrokeColor(colour(slice.hex))
        context.addArc(center: centre, radius: radius, startAngle: angle - gap / 2,
                       endAngle: angle - sweep + gap / 2, clockwise: true)
        context.strokePath()
        angle -= sweep
    }
}

func png(pixels: Int) -> Data {
    let context = CGContext(data: nil, width: pixels, height: pixels, bitsPerComponent: 8, bytesPerRow: 0,
                            space: CGColorSpace(name: CGColorSpace.sRGB)!,
                            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    context.interpolationQuality = .high
    context.scaleBy(x: CGFloat(pixels) / 1024, y: CGFloat(pixels) / 1024)
    draw(in: context)
    return NSBitmapImageRep(cgImage: context.makeImage()!).representation(using: .png, properties: [:])!
}

try FileManager.default.createDirectory(at: iconSet, withIntermediateDirectories: true)
var images: [String] = []
for points in [16, 32, 128, 256, 512] {
    for scale in [1, 2] {
        let name = "icon_\(points)@\(scale)x.png"
        try png(pixels: points * scale).write(to: iconSet.appendingPathComponent(name))
        images.append("""
            { "filename" : "\(name)", "idiom" : "mac", "scale" : "\(scale)x", "size" : "\(points)x\(points)" }
        """)
    }
}
let info = "\"info\" : { \"author\" : \"xcode\", \"version\" : 1 }"
try "{\n  \"images\" : [\n\(images.joined(separator: ",\n"))\n  ],\n  \(info)\n}\n"
    .write(to: iconSet.appendingPathComponent("Contents.json"), atomically: true, encoding: .utf8)
try "{\n  \(info)\n}\n"
    .write(to: folder.appendingPathComponent("Contents.json"), atomically: true, encoding: .utf8)
print("Wrote \(images.count) images to \(iconSet.path)")

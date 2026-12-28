import AppKit
import SwiftUI
import Testing
@testable import Spacious

@MainActor
@Suite("Reduce Motion")
struct MotionTests {
    @Observable final class Source { var on = false }
    final class Seen { var animations: [Bool] = [] }

    /// Changes in two ways: from outside with `withAnimation`, as ScanModel does,
    /// or through an `animation` modifier, as the hover effects do.
    private struct Probe: View {
        let source: Source
        let seen: Seen
        let modifier: Bool

        var body: some View {
            let box = Color.red
                .frame(width: source.on ? 100 : 50, height: 50)
                .transaction { seen.animations.append($0.animation != nil) }
            if modifier { box.animation(.smooth, value: source.on) } else { box }
        }
    }

    @Test("A view gets an animation only while Reduce Motion is off",
          arguments: [true, false], [true, false])
    func rule(reduced: Bool, modifier: Bool) {
        let source = Source(), seen = Seen()
        let host = NSHostingView(rootView: Probe(source: source, seen: seen, modifier: modifier)
            .modifier(MotionRule(isReduced: reduced)))
        host.frame = CGRect(x: 0, y: 0, width: 200, height: 200)
        host.layoutSubtreeIfNeeded()
        seen.animations = []

        if modifier { source.on = true } else { withAnimation(.smooth) { source.on = true } }
        host.layoutSubtreeIfNeeded()

        #expect(!seen.animations.isEmpty)
        #expect(seen.animations.contains(true) == !reduced)
    }
}

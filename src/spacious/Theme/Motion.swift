import SwiftUI

extension EnvironmentValues {
    /// True while the system asks for less motion. Views that move without end
    /// read it. `MotionRule` covers every other animation.
    @Entry var isMotionReduced = false
}

/// Stops every animation below it, wherever the change starts.
struct MotionRule: ViewModifier {
    let isReduced: Bool

    func body(content: Content) -> some View {
        content
            .environment(\.isMotionReduced, isReduced)
            .transaction { transaction in
                guard isReduced else { return }
                transaction.animation = nil
                // Covers the `animation` modifiers further down.
                transaction.disablesAnimations = true
            }
    }
}

private struct SystemMotionRule: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var isReduced

    func body(content: Content) -> some View {
        content.modifier(MotionRule(isReduced: isReduced))
    }
}

extension View {
    /// Follows the Reduce Motion setting. Put it at the top of each window.
    func followsReduceMotion() -> some View { modifier(SystemMotionRule()) }
}

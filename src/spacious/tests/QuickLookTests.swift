import Foundation
import Testing
@testable import Spacious

@Suite("Quick Look")
struct QuickLookTests {
    private let a = URL(fileURLWithPath: "/preview/a.txt")
    private let b = URL(fileURLWithPath: "/preview/b.txt")

    @Test("The spacebar opens the first selected item and closes the panel again")
    func toggle() {
        #expect(QuickLook.toggled(nil, items: [a, b]) == a)
        #expect(QuickLook.toggled(b, items: [a, b]) == nil)
        #expect(QuickLook.toggled(nil, items: []) == nil)
    }

    @Test("An open panel follows the selection, and a closed one stays closed")
    func follow() {
        #expect(QuickLook.followed(a, items: [b]) == b)
        #expect(QuickLook.followed(b, items: [a, b]) == b)
        #expect(QuickLook.followed(a, items: []) == nil)
        #expect(QuickLook.followed(nil, items: [b]) == nil)
    }
}

import App
import Valet
import XCTest

final class SessionTests: XCTestCase {
    func test_unsignedProcessLacksTheEntitlement() {
        XCTAssertThrowsError(try Session().save("secret")) { XCTAssertEqual($0 as? KeychainError, .missingEntitlement) }
        XCTAssertThrowsError(try Session().token())
    }

    func test_oneObjectPerConfiguration() {
        let identifier = Identifier(nonEmpty: "Druidia")!
        let first = Valet.valet(with: identifier, accessibility: .whenUnlocked)
        XCTAssertTrue(first === Valet.valet(with: identifier, accessibility: .whenUnlocked))
        XCTAssertNotEqual(first, Valet.valet(with: identifier, accessibility: .afterFirstUnlock))
        XCTAssertEqual(first.accessibility.description, "AccessibleWhenUnlocked")
    }
}

import Dependencies
import XCTest
@testable import MyApp

final class XCTestDependenciesOverrideTests: XCTestCase {
    func testOverrideIsUsed() {
        let message = withDependencies {
            $0.messageClient = MessageClient(message: { "overridden" })
        } operation: {
            MessageFeature().message()
        }

        XCTAssertEqual(message, "overridden")
    }
}

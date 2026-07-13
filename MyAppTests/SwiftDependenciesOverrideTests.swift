import DependenciesTestSupport
import Testing
@testable import MyApp

@Suite(
    .dependencies {
        $0.messageClient = MessageClient(message: { "overridden" })
    }
)
struct SwiftDependenciesOverrideTests {
    @Test
    func overrideIsUsed() {
        #expect(MessageFeature().message() == "overridden")
    }
}

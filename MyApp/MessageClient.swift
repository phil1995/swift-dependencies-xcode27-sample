import Dependencies
import DependenciesMacros

@DependencyClient
struct MessageClient: Sendable {
    var message: @Sendable () -> String = { "live" }
}

extension MessageClient: DependencyKey {
    static let liveValue = Self()
    static let testValue = Self()
}

extension DependencyValues {
    var messageClient: MessageClient {
        get { self[MessageClient.self] }
        set { self[MessageClient.self] = newValue }
    }
}

struct MessageFeature {
    @Dependency(\.messageClient) private var messageClient

    func message() -> String {
        messageClient.message()
    }
}

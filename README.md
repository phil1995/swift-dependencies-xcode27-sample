# swift-dependencies Xcode 27 sample

Minimal reproduction showing that overrides from
[swift-dependencies](https://github.com/pointfreeco/swift-dependencies) 1.14.1 are ignored when
tests run with Xcode 27 beta.

The test target contains the same assertion in both Swift Testing and XCTest. The Xcode 26 CI job
is expected to pass, while the Xcode 27 beta job is expected to fail because the dependency returns
`"live"` instead of the overridden value.

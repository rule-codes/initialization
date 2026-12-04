public import Initialization

extension Fixture {

    public struct Zero: Initialization.`Protocol` {
        public init() {}
    }
}

extension Fixture.Zero {
    public func make() -> Int { 0 }
}

public import Initialization

extension Fixture {

    public struct Zero: Initialization.Source {
        public init() {}
    }
}

extension Fixture.Zero {
    public func make() -> Int { 0 }
}

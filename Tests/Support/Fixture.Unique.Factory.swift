public import Initialization

extension Fixture.Unique {

    public struct Factory: Initialization.`Protocol` {
        public init() {}
    }
}

extension Fixture.Unique.Factory {
    public func make() -> Fixture.Unique { Fixture.Unique() }
}

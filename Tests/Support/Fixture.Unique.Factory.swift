public import Initialization

extension Fixture.Unique {

    public struct Factory: Initialization.Source {
        public init() {}
    }
}

extension Fixture.Unique.Factory {
    public func make() -> Fixture.Unique { Fixture.Unique() }
}

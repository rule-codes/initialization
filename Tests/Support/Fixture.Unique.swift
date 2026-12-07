public import Initialization

extension Fixture {

    public struct Unique: ~Copyable, Initialization.`Protocol` {

        public var count: Int

        public init() {
            self.count = 0
        }
    }
}

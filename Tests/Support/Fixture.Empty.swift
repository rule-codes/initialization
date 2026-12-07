public import Initialization

extension Fixture {

    public struct Empty: Initialization.`Protocol`, Equatable {

        public var count: Int

        public init() {
            self.count = 0
        }
    }
}

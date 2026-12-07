public import Initialization

extension Fixture {

    public struct Bag: Initialization.`Protocol`, Equatable {

        public var elements: [String]

        public init() {
            self.elements = []
        }
    }
}

extension Fixture.Bag {

    public mutating func append(_ element: String) {
        elements.append(element)
    }
}

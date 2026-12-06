public import Initialization

extension Fixture {

    public struct Bag: Initiable, Equatable {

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

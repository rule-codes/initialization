public import Initialization

extension Fixture {

    public struct Fallible: Initialization.`Protocol`, Equatable {

        public init() throws(Failure) {
            throw .refused
        }
    }
}

extension Fixture.Fallible {

    public enum Failure: Swift::Error, Equatable {
        case refused
    }
}

extension Initialization {

    public protocol `Protocol`: ~Copyable {

        associatedtype Failure: Swift::Error = Never

        init() throws(Failure)
    }
}

public typealias Initiable = Initialization.`Protocol`

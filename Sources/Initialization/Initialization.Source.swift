extension Initialization {

    public protocol Source<Element, Failure>: ~Copyable {

        associatedtype Element: ~Copyable

        associatedtype Failure: Swift::Error = Never

        borrowing func make() throws(Failure) -> Element
    }
}

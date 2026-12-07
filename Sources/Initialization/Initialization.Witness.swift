extension Initialization {

    /// A type-erased initializer: it holds its source in an existential, whose inline buffer of three words keeps a
    /// small source (a closure, or a conformer of up to three words) off the heap.
    public struct Witness<Element, Failure: Swift::Error>: Initialization.`Protocol` {
        @usableFromInline
        internal let _source: any Initialization.`Protocol`<Element, Failure>

        @inlinable
        public init(_ make: @escaping () throws(Failure) -> Element) {
            self._source = Closure(make: make)
        }
    }
}

extension Initialization.Witness {

    @inlinable
    public borrowing func make() throws(Failure) -> Element {
        try _source.make()
    }
}

extension Initialization.Witness {

    /// Erases `source`; a witness given as its own source is taken as it is, not wrapped again.
    @inlinable
    public init<Source: Initialization.`Protocol`>(_ source: Source)
    where Source.Element == Element, Source.Failure == Failure {
        if let witness = source as? Self {
            self = witness
        } else {
            self._source = source
        }
    }
}

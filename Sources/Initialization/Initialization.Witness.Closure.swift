extension Initialization.Witness {

    /// A closure as a source of a witness: two words, held in the existential's inline buffer.
    @usableFromInline
    internal struct Closure: Initialization.`Protocol` {
        @usableFromInline
        internal let _make: () throws(Failure) -> Element

        @inlinable
        internal init(make: @escaping () throws(Failure) -> Element) {
            self._make = make
        }
    }
}

extension Initialization.Witness.Closure {

    @inlinable
    internal func make() throws(Failure) -> Element {
        try _make()
    }
}

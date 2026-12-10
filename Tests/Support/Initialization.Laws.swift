public import Initialization

extension Initialization {

    @frozen
    public enum Laws {}
}

extension Initialization.Laws {

    @inlinable
    public static func determinism<T: Initialization.`Protocol` & ~Copyable, O: Equatable>(
        _ type: T.Type,
        observe: (borrowing T) -> O
    ) throws(T.Failure) -> Bool {
        let first = try T()
        let second = try T()
        return observe(first) == observe(second)
    }

    @inlinable
    public static func independence<T: Initialization.`Protocol` & ~Copyable, O: Equatable>(
        _ type: T.Type,
        after mutate: (inout T) -> Void,
        observe: (borrowing T) -> O
    ) throws(T.Failure) -> Bool {
        var first = try T()
        let before = observe(first)
        mutate(&first)
        let second = try T()
        return observe(second) == before
    }

    @inlinable
    public static func emptiness<T: Initialization.`Protocol` & Swift.Collection>(
        _ type: T.Type
    ) throws(T.Failure) -> Bool {
        let value = try T()
        return value.isEmpty && value.startIndex == value.endIndex
    }
}

extension Initialization.Laws {

    @inlinable
    public static func determinism<S: Initialization.Source & ~Copyable, O: Equatable>(
        _ source: borrowing S,
        observe: (borrowing S.Element) -> O
    ) throws(S.Failure) -> Bool where S.Element: ~Copyable {
        let first = try source.make()
        let second = try source.make()
        return observe(first) == observe(second)
    }

    @inlinable
    public static func independence<S: Initialization.Source & ~Copyable, O: Equatable>(
        _ source: borrowing S,
        after mutate: (inout S.Element) -> Void,
        observe: (borrowing S.Element) -> O
    ) throws(S.Failure) -> Bool where S.Element: ~Copyable {
        var first = try source.make()
        let before = observe(first)
        mutate(&first)
        let second = try source.make()
        return observe(second) == before
    }
}

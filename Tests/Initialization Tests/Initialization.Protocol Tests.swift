import Initialization_Test_Support
import Testing

enum `Initialization.Protocol Tests` {}

extension `Initialization.Protocol Tests` {
    @Suite
    struct `Conformers construct empty instances through direct and generic initialization` {
    }
}

extension `Initialization.Protocol Tests`.`Conformers construct empty instances through direct and generic initialization` {
    @Suite struct `Copyable conformers construct empty instances directly and generically` {}

    @Suite struct `Noncopyable conformers construct empty instances directly and generically` {}

    @Suite struct `An initialized growable value starts empty and accepts later elements` {}

    @Suite(.serialized) struct `Repeated initialization preserves the empty value` {}
}

extension `Initialization.Protocol Tests`.`Conformers construct empty instances through direct and generic initialization`.`Copyable conformers construct empty instances directly and generically` {

    @Test
    func `Copyable conformer constructs its empty value via init`() {
        let value = Fixture.Empty()
        #expect(value.count == 0)
    }

    @Test
    func `generic factory constructs an Initialization.Protocol conformer from the type alone`() {
        let value: Fixture.Empty = Fixture.make()
        #expect(value == Fixture.Empty())
    }
}

extension `Initialization.Protocol Tests`.`Conformers construct empty instances through direct and generic initialization`.`Noncopyable conformers construct empty instances directly and generically` {

    @Test
    func `move-only conformer constructs its empty value via init`() {
        let value = Fixture.Unique()
        #expect(value.count == 0)
    }

    @Test
    func `the generic factory constructs a move-only Initialization.Protocol conformer through the suppression`() {
        let value: Fixture.Unique = Fixture.make()
        #expect(value.count == 0)
    }

    @Test
    func `the Initiable typealias constrains a move-only conformer like the protocol`() {
        func make<T: Initiable & ~Copyable>(_: T.Type) throws(T.Failure) -> T {
            try T()
        }
        let value = make(Fixture.Unique.self)
        #expect(value.count == 0)
    }
}

extension `Initialization.Protocol Tests`.`Conformers construct empty instances through direct and generic initialization`.`An initialized growable value starts empty and accepts later elements` {

    @Test
    func `a growable discipline starts empty then grows via its own mutation`() {
        var bag: Fixture.Bag = Fixture.make()
        #expect(bag.elements.isEmpty)
        bag.append("a")
        bag.append("b")
        #expect(bag.elements == ["a", "b"])
    }
}

extension `Initialization.Protocol Tests`.`Conformers construct empty instances through direct and generic initialization`.`Repeated initialization preserves the empty value` {

    @Test
    func `repeated empty construction stays correct under load`() {
        for _ in 0..<1_000 {
            let value = Fixture.Empty()
            #expect(value.count == 0)
        }
    }
}

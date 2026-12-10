import Initialization_Test_Support
import Testing

enum `Initialization.Protocol Tests` {}

extension `Initialization.Protocol Tests` {

    @Suite
    struct `A conformer keeps the laws` {

        @Test
        func `a copyable conformer keeps determinism and independence`() {
            let deterministic = Initialization.Laws.determinism(Fixture.Bag.self) { $0.elements }
            let independent = Initialization.Laws.independence(
                Fixture.Bag.self,
                after: { $0.elements.append("a") },
                observe: { $0.elements }
            )
            #expect(deterministic)
            #expect(independent)
        }

        @Test
        func `a noncopyable conformer keeps determinism and independence`() {
            let deterministic = Initialization.Laws.determinism(Fixture.Unique.self) { $0.count }
            let independent = Initialization.Laws.independence(
                Fixture.Unique.self,
                after: { $0.count += 1 },
                observe: { $0.count }
            )
            #expect(deterministic)
            #expect(independent)
        }

        @Test
        func `a fallible conformer's laws throw its typed error`() {
            let result = Result { () throws(Fixture.Refusal) -> Bool in
                try Initialization.Laws.determinism(Fixture.Fallible.self) { _ in 0 }
            }
            #expect(result == .failure(.refused))
        }
    }

    @Suite
    struct `Initiable is the protocol` {

        @Test
        func `Initiable constrains a noncopyable conformer like the protocol`() {
            func make<T: Initiable & ~Copyable>(_: T.Type) throws(T.Failure) -> T {
                try T()
            }
            let value = make(Fixture.Unique.self)
            #expect(value.count == 0)
        }
    }
}

import Initialization_Test_Support
import Testing

enum `Initialization.Source Tests` {}

extension `Initialization.Source Tests` {

    @Suite
    struct `A source keeps the laws` {

        @Test
        func `a source of copyable elements keeps determinism and independence`() {
            let deterministic = Initialization.Laws.determinism(Fixture.Zero()) { $0 }
            let independent = Initialization.Laws.independence(
                Fixture.Zero(),
                after: { $0 += 1 },
                observe: { $0 }
            )
            #expect(deterministic)
            #expect(independent)
        }

        @Test
        func `a source of noncopyable elements keeps determinism and independence`() {
            let deterministic = Initialization.Laws.determinism(Fixture.Factory()) { $0.count }
            let independent = Initialization.Laws.independence(
                Fixture.Factory(),
                after: { $0.count += 1 },
                observe: { $0.count }
            )
            #expect(deterministic)
            #expect(independent)
        }

        @Test
        func `a fallible source's laws throw its typed error`() {
            let result = Result { () throws(Fixture.Refusal) -> Bool in
                try Initialization.Laws.determinism(Fixture.Refusing()) { $0 }
            }
            #expect(result == .failure(.refused))
        }
    }
}

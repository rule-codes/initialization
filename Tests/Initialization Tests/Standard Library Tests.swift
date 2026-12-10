import Initialization_Test_Support
import Testing

enum `Standard Library Tests` {}

extension `Standard Library Tests` {

    @Suite
    struct `The standard collections keep the laws` {

        static func holds<T: Initiable & RangeReplaceableCollection & Equatable>(
            _ type: T.Type,
            element: T.Element
        ) -> Bool where T.Failure == Never {
            let empty = Initialization.Laws.emptiness(type)
            let deterministic = Initialization.Laws.determinism(type) { $0 }
            let independent = Initialization.Laws.independence(type, after: { $0.append(element) }, observe: { $0 })
            return empty && deterministic && independent
        }

        @Test
        func `an array starts empty`() {
            let holds = Self.holds([Int].self, element: 1)
            #expect(holds)
        }

        @Test
        func `a contiguous array starts empty`() {
            let holds = Self.holds(ContiguousArray<Int>.self, element: 1)
            #expect(holds)
        }

        @Test
        func `an array slice starts empty`() {
            let holds = Self.holds(ArraySlice<Int>.self, element: 1)
            #expect(holds)
        }

        @Test
        func `a string starts empty`() {
            let holds = Self.holds(String.self, element: "a")
            #expect(holds)
        }

        @Test
        func `a substring starts empty`() {
            let holds = Self.holds(Substring.self, element: "a")
            #expect(holds)
        }

        @Test
        func `a set starts empty`() {
            let empty = Initialization.Laws.emptiness(Set<Int>.self)
            let independent = Initialization.Laws.independence(
                Set<Int>.self,
                after: { $0.insert(1) },
                observe: { $0 }
            )
            #expect(empty)
            #expect(independent)
        }

        @Test
        func `a dictionary starts empty`() {
            let empty = Initialization.Laws.emptiness([String: Int].self)
            let independent = Initialization.Laws.independence(
                [String: Int].self,
                after: { $0["a"] = 1 },
                observe: { $0 }
            )
            #expect(empty)
            #expect(independent)
        }
    }
}

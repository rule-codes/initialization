import Initialization
import Testing

enum `Initialization.Source Tests` {}

extension `Initialization.Source Tests` {
    @Suite
    struct `Initialization conformers produce values through the generic protocol` {
        @Test
        func `a conforming producer works through the generic protocol surface`() {
            #expect(produce(Fixture()) == 0)
        }
    }
}

private struct Fixture: Initialization.Source {}

extension Fixture {
    func make() -> Int { 0 }
}

private func produce<Producer: Initialization.Source>(_ producer: Producer) -> Producer.Element
where Producer.Failure == Never {
    producer.make()
}

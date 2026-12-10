import Initialization

enum Fixture {}

extension Fixture {

    struct Bag: Initialization.`Protocol` {
        var elements: [String]

        init() {
            self.elements = []
        }
    }

    struct Unique: ~Copyable, Initialization.`Protocol` {
        var count: Int

        init() {
            self.count = 0
        }
    }

    struct Fallible: Initialization.`Protocol` {
        init() throws(Refusal) {
            throw .refused
        }
    }

    enum Refusal: Swift.Error, Equatable {
        case refused
    }
}

extension Fixture {

    struct Zero: Initialization.Source {
        func make() -> Int { 0 }
    }

    struct Factory: Initialization.Source {
        func make() -> Fixture.Unique { Fixture.Unique() }
    }

    struct Refusing: Initialization.Source {
        func make() throws(Refusal) -> Int {
            throw .refused
        }
    }
}

# initialization

Use this package when generic code has to make a value from nothing: from its type alone, via Initialization.Protocol (also named Initiable), which a ~Copyable type or one whose init() throws a typed error can adopt; or from a value that makes elements on request, via Initialization.Source.

Class: atom.

## Products

- `Initialization` (library)
- `Initialization Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Initialization

- `Initiable` (typealias)
- `Initialization` (enum)
- `Initialization.Protocol` (protocol)
- `Initialization.Source` (protocol)

### Initialization_Test_Support

- `Initialization.Laws` (enum)

## Laws

- `Initialization.Laws.determinism(_:observe:)`
- `Initialization.Laws.emptiness(_:)`
- `Initialization.Laws.independence(_:after:observe:)`

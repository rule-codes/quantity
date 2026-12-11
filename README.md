# quantity

Use this package when a number is an amount of something physical (a length, a mass, a force, a decay rate) and must never be mixed up with an amount of another kind.

Class: atom.

## Products

- `Quantity` (library)
- `Quantity Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Quantity

- `Quantity` (enum)
- `Quantity.Dimension` (struct)
- `Quantity.Dimension.Exponent` (struct)
- `Quantity.Kind` (protocol)

## Laws

- `Quantity.Laws.addition(_:_:_:)`
- `Quantity.Laws.comparison(_:_:_:)`
- `Quantity.Laws.construction(_:_:)`
- `Quantity.Laws.dimension(_:)`
- `Quantity.Laws.division(_:_:by:)`
- `Quantity.Laws.scaling(_:_:by:)`

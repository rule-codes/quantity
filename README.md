# quantity

Use this package when a number is an amount of something physical (a length, a mass, a force, a decay rate) and must never be mixed up with an amount of another kind.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/quantity", branch: "main")`
- `.product(name: "Quantity", package: "quantity")`
- `.product(name: "Quantity Test Support", package: "quantity")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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
- `Quantity.Dimension.Error` (enum)
- `Quantity.Dimension.Exponent` (struct)
- `Quantity.Kind` (protocol)

### Quantity_Test_Support

- `Quantity.Laws` (enum)

## Laws

- `Quantity.Laws.addition(_:_:_:)`
- `Quantity.Laws.comparison(_:_:_:)`
- `Quantity.Laws.construction(_:_:)`
- `Quantity.Laws.dimension(_:)`
- `Quantity.Laws.division(_:_:by:)`
- `Quantity.Laws.scaling(_:_:by:)`

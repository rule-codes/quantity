# quantity

Use this package when a number is an amount of something physical (a length, a mass, a force, a decay rate) and must never be mixed up with an amount of another kind. Each kind is a tag that conforms to `Quantity.Kind` and states its `Quantity.Dimension`, and an amount is a `Tagged<Kind, Scalar>` of swift-tagged. This package gives every such amount its arithmetic once. The quantity atoms (swift-length, swift-mass, swift-force and the others) declare the kinds and the equations between them.

## Laws

- An amount is stored in its kind's coherent SI unit, and is laid out exactly as its scalar. The scalar may be any number type the operations allow, complex ones included.
- A `Quantity.Dimension` is seven exponents, each a `Quantity.Dimension.Exponent`,, one for each base dimension of the International System of Quantities: length, mass, time, electric current, thermodynamic temperature, amount of substance and luminous intensity. A product adds the exponents and a quotient subtracts them. `Quantity.Dimension.one` has every exponent zero.
- The kind, not the dimension, decides what may be added: two kinds with one dimension, such as torque and energy, stay apart.
- Amounts of one kind add, subtract and negate as their scalars do, scale by a number, and divide by a number. Two amounts of one kind divide to a pure number, their ratio. Equality, hashing and order are those of the scalar.
- Division by a number is preferred to the ratio, so `amount / 3` is an amount even where the literal could be read as an amount.
- `Kind.amount(_:)` makes an amount from its scalar in the coherent SI unit, as it is: no sign or range is checked. A kind's own atom adds factories named for units and states what values make sense. `Tagged` itself gets no public initializer here; construction belongs to the kind.

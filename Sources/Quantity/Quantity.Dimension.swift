extension Quantity {
    /// A dimension: the exponents of the seven base dimensions of the International System of Quantities,
    /// length, mass, time, electric current, thermodynamic temperature, amount of substance and luminous intensity.
    public struct Dimension: Hashable, Sendable {
        public var length: Exponent
        public var mass: Exponent
        public var time: Exponent
        public var current: Exponent
        public var temperature: Exponent
        public var amount: Exponent
        public var luminosity: Exponent

        @inlinable
        public init(
            length: Exponent = 0,
            mass: Exponent = 0,
            time: Exponent = 0,
            current: Exponent = 0,
            temperature: Exponent = 0,
            amount: Exponent = 0,
            luminosity: Exponent = 0
        ) {
            self.length = length
            self.mass = mass
            self.time = time
            self.current = current
            self.temperature = temperature
            self.amount = amount
            self.luminosity = luminosity
        }
    }
}

extension Quantity.Dimension {
    /// The dimension of a pure number: every exponent zero.
    public static var one: Self { Self() }

    /// The dimension of the kind `Kind`.
    @inlinable
    public static func of<Kind: Quantity.Kind>(_: Kind.Type) -> Self { Kind.dimension }

    /// The dimension of a product: the exponents added.
    @inlinable
    public static func * (lhs: Self, rhs: Self) -> Self {
        Self(
            length: lhs.length + rhs.length,
            mass: lhs.mass + rhs.mass,
            time: lhs.time + rhs.time,
            current: lhs.current + rhs.current,
            temperature: lhs.temperature + rhs.temperature,
            amount: lhs.amount + rhs.amount,
            luminosity: lhs.luminosity + rhs.luminosity
        )
    }

    /// The dimension of a quotient: the exponents subtracted.
    @inlinable
    public static func / (lhs: Self, rhs: Self) -> Self {
        Self(
            length: lhs.length - rhs.length,
            mass: lhs.mass - rhs.mass,
            time: lhs.time - rhs.time,
            current: lhs.current - rhs.current,
            temperature: lhs.temperature - rhs.temperature,
            amount: lhs.amount - rhs.amount,
            luminosity: lhs.luminosity - rhs.luminosity
        )
    }
}

extension Quantity {
    @frozen public struct Dimension: Hashable {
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
    public static var one: Self { Self() }

    @inlinable
    public static func of<Kind: Quantity.Kind>(_: Kind.Type) -> Self { Kind.dimension }

    @inlinable
    public static func * (lhs: Self, rhs: Self) throws(Error) -> Self {
        try Self(
            length: lhs.length + rhs.length,
            mass: lhs.mass + rhs.mass,
            time: lhs.time + rhs.time,
            current: lhs.current + rhs.current,
            temperature: lhs.temperature + rhs.temperature,
            amount: lhs.amount + rhs.amount,
            luminosity: lhs.luminosity + rhs.luminosity
        )
    }

    @inlinable
    public static func / (lhs: Self, rhs: Self) throws(Error) -> Self {
        try Self(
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

extension Quantity.Dimension {
    /// The power a base dimension is raised to in a dimension: a whole number, negative for a quotient.
    public struct Exponent: Hashable, Sendable {
        @usableFromInline
        var power: Int

        @inlinable
        public init(integerLiteral power: Int) {
            self.power = power
        }
    }
}

extension Quantity.Dimension.Exponent: ExpressibleByIntegerLiteral {}

extension Quantity.Dimension.Exponent {
    @inlinable
    static func + (lhs: Self, rhs: Self) -> Self {
        Self(integerLiteral: lhs.power + rhs.power)
    }

    @inlinable
    static func - (lhs: Self, rhs: Self) -> Self {
        Self(integerLiteral: lhs.power - rhs.power)
    }
}

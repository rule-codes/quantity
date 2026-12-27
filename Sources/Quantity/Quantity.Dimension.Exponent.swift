extension Quantity.Dimension {
    @frozen public struct Exponent: Hashable {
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
    static func + (lhs: Self, rhs: Self) throws(Quantity.Dimension.Error) -> Self {
        let (power, overflow) = lhs.power.addingReportingOverflow(rhs.power)
        guard !overflow else { throw .overflow }
        return Self(integerLiteral: power)
    }

    @inlinable
    static func - (lhs: Self, rhs: Self) throws(Quantity.Dimension.Error) -> Self {
        let (power, overflow) = lhs.power.subtractingReportingOverflow(rhs.power)
        guard !overflow else { throw .overflow }
        return Self(integerLiteral: power)
    }
}

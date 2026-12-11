public import Quantity

extension Quantity {

    @frozen
    public enum Laws {}
}

extension Quantity.Laws {

    @inlinable
    public static func dimension<Kind: Quantity.Kind>(_: Kind.Type) -> Bool {
        let dimension = Quantity.Dimension.of(Kind.self)
        return dimension == Kind.dimension
            && dimension / dimension == .one
            && dimension * .one == dimension
    }

    @inlinable
    public static func addition<Kind: Quantity.Kind, Scalar: SignedNumeric>(_: Kind.Type, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        let sum = Kind.amount(lhs) + Kind.amount(rhs)
        return sum == Kind.amount(lhs + rhs)
            && Kind.amount(lhs) - Kind.amount(lhs) == .zero
            && -(-Kind.amount(lhs)) == Kind.amount(lhs)
    }

    @inlinable
    public static func scaling<Kind: Quantity.Kind, Scalar: SignedNumeric>(_: Kind.Type, _ amount: Scalar, by factor: Scalar) -> Bool {
        Kind.amount(amount) * factor == Kind.amount(amount * factor)
            && factor * Kind.amount(amount) == Kind.amount(factor * amount)
    }
}

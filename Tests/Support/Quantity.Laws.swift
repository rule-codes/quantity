public import Quantity

extension Quantity {

    public enum Laws {}
}

extension Quantity.Laws {

    @inlinable
    public static func dimension<Kind: Quantity.Kind>(_: Kind.Type) -> Bool {
        let dimension = Quantity.Dimension.of(Kind.self)
        do throws(Quantity.Dimension.Error) {
            let quotient = try dimension / dimension
            let product = try dimension * .one
            return dimension == Kind.dimension && quotient == .one && product == dimension
        } catch {
            return false
        }
    }

    @inlinable
    public static func addition<Kind: Quantity.Kind, Scalar: SignedNumeric>(_: Kind.Type, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        let sum = Kind.amount(lhs) + Kind.amount(rhs)
        var total = Kind.amount(lhs)
        total += Kind.amount(rhs)
        return sum == Kind.amount(lhs + rhs)
            && total == sum
            && Kind.amount(lhs) - Kind.amount(lhs) == .zero
            && -(-Kind.amount(lhs)) == Kind.amount(lhs)
    }

    @inlinable
    public static func scaling<Kind: Quantity.Kind, Scalar: SignedNumeric>(_: Kind.Type, _ amount: Scalar, by factor: Scalar) -> Bool {
        var scaled = Kind.amount(amount)
        scaled *= factor
        return Kind.amount(amount) * factor == Kind.amount(amount * factor)
            && scaled == Kind.amount(amount * factor)
            && factor * Kind.amount(amount) == Kind.amount(factor * amount)
    }

    @inlinable
    public static func construction<Kind: Quantity.Kind, Scalar: Equatable>(_: Kind.Type, _ scalar: Scalar) -> Bool {
        Kind.amount(scalar).underlying == scalar
    }

    @inlinable
    public static func division<Kind: Quantity.Kind, Scalar: FloatingPoint>(_: Kind.Type, _ amount: Scalar, by divisor: Scalar) -> Bool {
        let quotient: Tagged<Kind, Scalar> = Kind.amount(amount) / divisor
        let ratio: Scalar = Kind.amount(amount) / Kind.amount(divisor)
        var divided = Kind.amount(amount)
        divided /= divisor
        return quotient == Kind.amount(amount / divisor) && divided == quotient && ratio == amount / divisor
    }

    @inlinable
    public static func comparison<Kind: Quantity.Kind, Scalar: Comparable & Hashable>(_: Kind.Type, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        let left = Kind.amount(lhs)
        let right = Kind.amount(rhs)
        return (left == right) == (lhs == rhs)
            && (left < right) == (lhs < rhs)
            && left.hashValue == lhs.hashValue
    }
}

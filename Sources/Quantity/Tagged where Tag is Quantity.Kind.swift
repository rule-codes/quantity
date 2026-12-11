public import Tagged

extension Tagged::Tagged where Tag: Quantity.Kind, Underlying: AdditiveArithmetic {
    @inlinable
    public static var zero: Self { Self(_unchecked: .zero) }

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying + rhs.underlying)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying - rhs.underlying)
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) {
        lhs = lhs + rhs
    }

    @inlinable
    public static func -= (lhs: inout Self, rhs: Self) {
        lhs = lhs - rhs
    }
}

extension Tagged::Tagged where Tag: Quantity.Kind, Underlying: SignedNumeric {
    @inlinable
    public static prefix func - (value: Self) -> Self {
        Self(_unchecked: -value.underlying)
    }
}

extension Tagged::Tagged where Tag: Quantity.Kind, Underlying: Numeric {
    @_disfavoredOverload
    @inlinable
    public static func * (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying * rhs)
    }

    @_disfavoredOverload
    @inlinable
    public static func * (lhs: Underlying, rhs: Self) -> Self {
        Self(_unchecked: lhs * rhs.underlying)
    }

    @inlinable
    public static func *= (lhs: inout Self, rhs: Underlying) {
        lhs = lhs * rhs
    }
}

extension Tagged::Tagged where Tag: Quantity.Kind, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying / rhs)
    }

    @_disfavoredOverload
    @inlinable
    public static func / (lhs: Self, rhs: Self) -> Underlying {
        lhs.underlying / rhs.underlying
    }

    @inlinable
    public static func /= (lhs: inout Self, rhs: Underlying) {
        lhs = lhs / rhs
    }
}

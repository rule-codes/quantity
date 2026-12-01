public import Tagged

extension Tagged::Tagged where Tag: Quantity.Kind, Underlying: AdditiveArithmetic {
    /// No amount of this kind.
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
    /// This amount scaled by a number.
    @_disfavoredOverload
    @inlinable
    public static func * (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying * rhs)
    }

    /// This amount scaled by a number.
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
    /// This amount divided by a number.
    @inlinable
    public static func / (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying / rhs)
    }

    /// How many times `rhs` goes into `lhs`: the ratio of two amounts of one kind, a pure number. It yields to
    /// division by a number, so `amount / 3` divides the amount even where the literal could be read as an amount.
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

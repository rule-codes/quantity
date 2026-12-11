public import Tagged

extension Quantity {
    public protocol Kind {
        static var dimension: Quantity.Dimension { get }
    }
}

extension Quantity.Kind {
    @inlinable
    public static func amount<Scalar>(_ scalar: Scalar) -> Tagged<Self, Scalar> {
        Tagged(_unchecked: scalar)
    }
}

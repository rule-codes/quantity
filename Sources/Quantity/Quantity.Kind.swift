public import Tagged

extension Quantity {
    /// A kind of quantity: length, mass, force, a decay rate. A `Tagged` value with such a tag is an amount of that
    /// kind, stored in its coherent SI unit.
    ///
    /// Two kinds may share a dimension and still be distinct, as torque and energy are, or frequency and a decay
    /// rate; the kind, not the dimension, decides what may be added to what.
    public protocol Kind {
        /// The kind's dimension, as exponents of the seven base dimensions.
        static var dimension: Quantity.Dimension { get }
    }
}

extension Quantity.Kind {
    /// An amount of this kind, given in its coherent SI unit. A kind's own atom adds factories named for units.
    @inlinable
    public static func amount<Scalar>(_ scalar: Scalar) -> Tagged<Self, Scalar> {
        Tagged(_unchecked: scalar)
    }
}

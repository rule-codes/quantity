import Quantity
import Quantity_Test_Support
import Testing

enum `Quantity Tests` {}

extension `Quantity Tests` {
    enum Distance: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1) }
    }

    enum Duration: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(time: 1) }
    }

    enum Speed: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1, time: -1) }
    }

    enum Rate: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
    }

    enum Boundless: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(length: -9_223_372_036_854_775_808) }
    }

    enum Pitch: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
    }
}

extension `Quantity Tests` {
    struct Gaussian: SignedNumeric, Hashable {
        var real: Int
        var imaginary: Int

        init(_ real: Int, _ imaginary: Int) {
            self.real = real
            self.imaginary = imaginary
        }

        init(integerLiteral value: Int) { self.init(value, 0) }

        init?<Source: BinaryInteger>(exactly source: Source) {
            guard let real = Int(exactly: source) else { return nil }
            self.init(real, 0)
        }

        var magnitude: Int { real * real + imaginary * imaginary }

        static func + (lhs: Self, rhs: Self) -> Self { Self(lhs.real + rhs.real, lhs.imaginary + rhs.imaginary) }

        static func - (lhs: Self, rhs: Self) -> Self { Self(lhs.real - rhs.real, lhs.imaginary - rhs.imaginary) }

        static func * (lhs: Self, rhs: Self) -> Self {
            Self(lhs.real * rhs.real - lhs.imaginary * rhs.imaginary, lhs.real * rhs.imaginary + lhs.imaginary * rhs.real)
        }

        static func *= (lhs: inout Self, rhs: Self) { lhs = lhs * rhs }
    }
}

extension `Quantity Tests` {
    @Suite struct `A dimension multiplies and divides by its exponents` {
        @Test func `A product adds the exponents and a quotient subtracts them`() throws {
            let length = Quantity.Dimension(length: 1)
            let time = Quantity.Dimension(time: 1)
            #expect(try length / time == Quantity.Dimension.of(`Quantity Tests`.Speed.self))
            #expect(try (length / time) * time == length)
        }

        @Test func `One is the identity, and a dimension over itself is one`() throws {
            let force = Quantity.Dimension(length: 1, mass: 1, time: -2)
            #expect(try force * .one == force)
            #expect(try force / force == .one)
        }

        @Test func `Each of the seven exponents adds in a product and subtracts in a quotient`() throws {
            let a = Quantity.Dimension(length: 1, mass: 2, time: 3, current: 4, temperature: 5, amount: 6, luminosity: 7)
            let b = Quantity.Dimension(length: 7, mass: -6, time: 5, current: -4, temperature: 3, amount: -2, luminosity: 1)
            #expect(try a * b == Quantity.Dimension(length: 8, mass: -4, time: 8, current: 0, temperature: 8, amount: 4, luminosity: 8))
            #expect(try a / b == Quantity.Dimension(length: -6, mass: 8, time: -2, current: 8, temperature: 2, amount: 8, luminosity: 6))
        }

        @Test func `A product or quotient whose exponent does not fit is refused`() throws {
            let largest = Quantity.Dimension(length: 9_223_372_036_854_775_807)
            let smallest = Quantity.Dimension(length: -9_223_372_036_854_775_808)
            let length = Quantity.Dimension(length: 1)
            #expect(try (largest / length) * length == largest)
            #expect(try (smallest * length) / length == smallest)
            #expect(throws: Quantity.Dimension.Error.overflow) { try largest * length }
            #expect(throws: Quantity.Dimension.Error.overflow) { try smallest / length }
            let holds = Quantity.Laws.dimension(`Quantity Tests`.Boundless.self)
            #expect(holds)
        }

        @Test func `One has every exponent zero`() {
            let one = Quantity.Dimension.one
            let exponents = [one.length, one.mass, one.time, one.current, one.temperature, one.amount, one.luminosity]
            #expect(exponents.allSatisfy { $0 == 0 })
        }

        @Test func `Two kinds may share a dimension`() {
            #expect(Quantity.Dimension.of(`Quantity Tests`.Rate.self) == Quantity.Dimension.of(`Quantity Tests`.Pitch.self))
        }
    }

    @Suite struct `Amounts of one kind add, scale and divide as their numbers do` {
        typealias Distance = Tagged<`Quantity Tests`.Distance, Double>

        @Test func `Addition and subtraction act on the amounts`() {
            var total = `Quantity Tests`.Distance.amount(Double(2)) + `Quantity Tests`.Distance.amount(Double(3))
            #expect(total == `Quantity Tests`.Distance.amount(Double(5)))
            total -= `Quantity Tests`.Distance.amount(Double(1))
            #expect(total.underlying == 4)
            #expect(-total == `Quantity Tests`.Distance.amount(Double(-4)))
            #expect(Distance.zero + total == total)
        }

        @Test func `Scaling by a number scales the amount`() {
            #expect(`Quantity Tests`.Distance.amount(Double(2)) * 3 == `Quantity Tests`.Distance.amount(Double(6)))
            #expect(3 * `Quantity Tests`.Distance.amount(Double(2)) == `Quantity Tests`.Distance.amount(Double(6)))
            #expect(`Quantity Tests`.Distance.amount(Double(6)) / 3 == `Quantity Tests`.Distance.amount(Double(2)))
        }

        @Test func `Dividing by a number literal divides the amount rather than taking a ratio`() {
            let third: Distance = `Quantity Tests`.Distance.amount(Double(6)) / 3
            #expect(third == `Quantity Tests`.Distance.amount(Double(2)))
        }

        @Test func `The ratio of two amounts of one kind is a pure number`() {
            let ratio: Double = `Quantity Tests`.Distance.amount(Double(6)) / `Quantity Tests`.Distance.amount(Double(2))
            #expect(ratio == 3)
        }

        @Test func `Amounts order as their numbers do`() {
            #expect(`Quantity Tests`.Distance.amount(Double(1)) < `Quantity Tests`.Distance.amount(Double(2)))
        }

        @Test func `An amount is laid out exactly as its number`() {
            #expect(MemoryLayout<Distance>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Tagged<`Quantity Tests`.Distance, Float>>.stride == MemoryLayout<Float>.stride)
        }
    }

    @Suite struct `A kind obeys the laws of its dimension and its amounts` {
        @Test func `The dimension of a kind is its own, and one is the identity`() {
            let distance = Quantity.Laws.dimension(`Quantity Tests`.Distance.self)
            let speed = Quantity.Laws.dimension(`Quantity Tests`.Speed.self)
            #expect(distance)
            #expect(speed)
        }

        @Test func `Amounts add, subtract and negate as their numbers do`() {
            for (lhs, rhs) in [(0, 0), (2, 3), (-4, 9), (100, -100)] {
                let holds = Quantity.Laws.addition(`Quantity Tests`.Duration.self, lhs, rhs)
                #expect(holds)
            }
        }

        @Test func `An amount is made from its number as it is, with no check`() {
            for scalar in [0, -5, 1.5, -Double.infinity, Double.greatestFiniteMagnitude] {
                let holds = Quantity.Laws.construction(`Quantity Tests`.Distance.self, scalar)
                #expect(holds)
            }
            #expect(`Quantity Tests`.Distance.amount(Double.nan).underlying.isNaN)
        }

        @Test func `Dividing by a number divides the amount, and two amounts divide to their ratio`() {
            for (amount, divisor) in [(6.0, 3.0), (-1.5, 0.5), (0, 7), (10, -4)] {
                let holds = Quantity.Laws.division(`Quantity Tests`.Speed.self, amount, by: divisor)
                #expect(holds)
            }
        }

        @Test func `Equality, hashing and order are those of the number`() {
            for (lhs, rhs) in [(0, 0), (2, 3), (3, 2), (-4, -4), (Int.min, Int.max)] {
                let holds = Quantity.Laws.comparison(`Quantity Tests`.Rate.self, lhs, rhs)
                #expect(holds)
            }
        }

        @Test func `Amounts accept a complex number`() {
            typealias Complex = `Quantity Tests`.Gaussian
            let sum = `Quantity Tests`.Distance.amount(Complex(1, 2)) + `Quantity Tests`.Distance.amount(Complex(3, -1))
            #expect(sum == `Quantity Tests`.Distance.amount(Complex(4, 1)))
            #expect(`Quantity Tests`.Distance.amount(Complex(1, 1)) * Complex(0, 1) == `Quantity Tests`.Distance.amount(Complex(-1, 1)))
            #expect(-`Quantity Tests`.Distance.amount(Complex(1, -1)) == `Quantity Tests`.Distance.amount(Complex(-1, 1)))
        }

        @Test func `Scaling an amount scales its number`() {
            for (amount, factor) in [(0, 5), (2, 3), (-4, 9), (7, -1)] {
                let holds = Quantity.Laws.scaling(`Quantity Tests`.Pitch.self, amount, by: factor)
                #expect(holds)
            }
        }
    }
}

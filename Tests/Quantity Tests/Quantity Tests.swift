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

    enum Pitch: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
    }
}

extension `Quantity Tests` {
    @Suite struct `A dimension multiplies and divides by its exponents` {
        @Test func `A product adds the exponents and a quotient subtracts them`() {
            let length = Quantity.Dimension(length: 1)
            let time = Quantity.Dimension(time: 1)
            #expect(length / time == Quantity.Dimension.of(`Quantity Tests`.Speed.self))
            #expect((length / time) * time == length)
        }

        @Test func `One is the identity, and a dimension over itself is one`() {
            let force = Quantity.Dimension(length: 1, mass: 1, time: -2)
            #expect(force * .one == force)
            #expect(force / force == .one)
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

        @Test func `Scaling an amount scales its number`() {
            for (amount, factor) in [(0, 5), (2, 3), (-4, 9), (7, -1)] {
                let holds = Quantity.Laws.scaling(`Quantity Tests`.Pitch.self, amount, by: factor)
                #expect(holds)
            }
        }
    }
}

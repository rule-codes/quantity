#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Quantity
    import Tagged
    import Testing

    enum Length: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1) }
    }

    extension Allocations {
        static let length: Tagged<Length, Double> = Length.amount(2.5)

        @Test
        func `Quantity Dimension of by hand`() {
            Self.record("Quantity.Dimension.of(_:)", expected: 0) {
                Benchmark.consume(Quantity.Dimension.of(Length.self))
            }
        }

        @Test
        func `Quantity Kind amount by hand`() {
            Self.record("Quantity.Kind.amount(_:)", expected: 0) {
                Benchmark.consume(Length.amount(2.5))
            }
        }

        @Test
        func `Tagged zero by hand`() {
            Self.record("Tagged::Tagged.zero", expected: 0) {
                Benchmark.consume(Tagged<Length, Double>.zero)
            }
        }

        @Test
        func `Tagged plus by hand`() {
            Self.record("Tagged::Tagged.+(_:_:)", expected: 0) {
                Benchmark.consume(Self.length + Self.length)
            }
        }

        @Test
        func `Tagged minus by hand`() {
            Self.record("Tagged::Tagged.-(_:_:)", expected: 0) {
                Benchmark.consume(Self.length - Self.length)
            }
        }

        @Test
        func `Tagged add in place by hand`() {
            Self.record("Tagged::Tagged.+=(_:_:)", expected: 0) {
                var value = Self.length
                value += Self.length
                Benchmark.consume(value)
            }
        }

        @Test
        func `Tagged subtract in place by hand`() {
            Self.record("Tagged::Tagged.-=(_:_:)", expected: 0) {
                var value = Self.length
                value -= Self.length
                Benchmark.consume(value)
            }
        }

        @Test
        func `Tagged negation by hand`() {
            Self.record("Tagged::Tagged.prefix -(_:)", expected: 0) {
                Benchmark.consume(-Self.length)
            }
        }

        @Test
        func `Tagged multiply in place by hand`() {
            Self.record("Tagged::Tagged.*=(_:_:)", expected: 0) {
                var value = Self.length
                value *= 3
                Benchmark.consume(value)
            }
        }

        @Test
        func `Tagged divide by hand`() {
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(Self.length / 2.0)
                Benchmark.consume((Self.length / Self.length) as Double)
            }
        }

        @Test
        func `Tagged divide in place by hand`() {
            Self.record("Tagged::Tagged./=(_:_:)", expected: 0) {
                var value = Self.length
                value /= 2
                Benchmark.consume(value)
            }
        }
    }
#endif

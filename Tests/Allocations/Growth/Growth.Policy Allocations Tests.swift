#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Growth
    import Testing

    extension Allocations {
        @Test
        func `Growth.Policy.capacity(from:) makes no allocation`() {
            let count: Growth.Policy<Int>.Count = 4
            Self.record("Growth.Policy.capacity(from:)", expected: 0) {
                do throws(Growth.Policy<Int>.Error) {
                    Benchmark.consume(try Growth.Policy<Int>.doubling.capacity(from: count))
                } catch {}
            }
        }

        @Test
        func `Growth.Policy.custom(_:) makes no allocation`() {
            Self.record("Growth.Policy.custom(_:)", expected: 0) {
                Benchmark.consume(Growth.Policy<Int>.custom { count throws(Growth.Policy<Int>.Error) in count })
            }
        }

        // CEILING: The policy keeps its ratio in the context of an escaping closure: one allocation.
        @Test
        func `Growth.Policy.factor(_:) makes one allocation`() throws(Ratio<Int, Int>.Error) {
            let ratio = try Ratio<Int, Int>(numerator: 3, denominator: 2)
            Self.record("Growth.Policy.factor(_:)", expected: 1) {
                do throws(Growth.Policy<Int>.Error) {
                    Benchmark.consume(try Growth.Policy<Int>.factor(ratio))
                } catch {}
            }
        }
    }
#endif

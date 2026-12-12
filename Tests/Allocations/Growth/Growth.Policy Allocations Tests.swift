#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Growth
    import Testing

    extension Allocations {
        // SAFETY: set once at first use and never mutated.
        nonisolated(unsafe) static let policyRatio: Ratio<Int, Int>? = try? .init(numerator: 3, denominator: 2)
        // SAFETY: set once at first use and never mutated.
        nonisolated(unsafe) static let policyCount: Growth.Policy<Int>.Count = 4

        @Test
        func `Growth.Policy.capacity(from:) makes no allocation`() {
            Self.record("Growth.Policy.capacity(from:)", expected: 0) {
                Benchmark.consume(try? Growth.Policy<Int>.doubling.capacity(from: Self.policyCount))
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
        func `Growth.Policy.factor(_:) makes one allocation`() {
            Self.record("Growth.Policy.factor(_:)", expected: 1) {
                Benchmark.consume(Self.policyRatio.flatMap { try? Growth.Policy<Int>.factor($0) })
            }
        }
    }
#endif

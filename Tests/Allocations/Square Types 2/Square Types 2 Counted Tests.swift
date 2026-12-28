#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Square_Types_1
    import Square_Types_2
    import Testing

    extension Allocations {
        @Test
        func `A token reply's mirror, which hides the tokens`() {
            let reply = Square.ObtainTokenResponse()
            Self.record("Square.ObtainTokenResponse.customMirror", expected: 6) {
                Benchmark.consume(reply.customMirror)
            }
        }
    }
#endif

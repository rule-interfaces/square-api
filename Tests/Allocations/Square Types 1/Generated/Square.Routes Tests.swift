#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Square_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Square.Encoded.Fields.shape", expected: 1) { Benchmark.consume(Square.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("Square.Encoded.Fields.serialize(_:into:)", expected: 1) {
                    do { Benchmark.consume(try Square.Encoded<Swift.Int64>.fields.serialize(Square.Encoded(1), into: &node)) } catch {}
                }
            }
            Self.record("Square.Indirect.init(_:)", expected: 1) { Benchmark.consume(Square.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Square.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Square.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Square.Indirect<Swift.Int64>.coder
                let value = Square.Indirect<Swift.Int64>(1)
                var buffer = Square.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Square.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif

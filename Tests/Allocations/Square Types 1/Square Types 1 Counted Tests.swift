#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import JSON
    import Square_Types_1
    import Testing

    extension Allocations {
        @Test
        func `A webhook subscription's mirror, which hides its key`() {
            let subscription = Square.WebhookSubscription()
            Self.record("Square.WebhookSubscription.customMirror", expected: 6) {
                Benchmark.consume(subscription.customMirror)
            }
        }

        @Test
        func `A part of a multipart body written as JSON`() {
            let fields = Square.Encoded<Square.WebhookSubscription>.Fields()
            let part = Square.Encoded(Square.WebhookSubscription())
            var node = Form.Node.value("")
            Self.record("Square.Encoded.Fields.serialize(_:into:)", expected: 1) {
                do throws(Form.Error) {
                    try fields.serialize(part, into: &node)
                } catch {}
            }
        }
    }
#endif

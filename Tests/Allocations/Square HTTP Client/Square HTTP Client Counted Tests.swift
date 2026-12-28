#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Square
    import Square_HTTP_Client
    import Testing

    extension Allocations {
        private static var network: HTTP.Client {
            HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
        }

        @Test
        func `Client with an access token`() {
            let network = Self.network
            Self.record("Square.client(token:at:version:over:)", expected: 17) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Square.client(token: "token", over: network))
                } catch {}
            }
        }

        @Test
        func `Client with the application's secret`() {
            let network = Self.network
            Self.record("Square.client(secret:at:version:over:)", expected: 17) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Square.client(secret: "secret", over: network))
                } catch {}
            }
        }

        @Test
        func `Client that signs nothing`() {
            let network = Self.network
            Self.record("Square.client(at:version:over:)", expected: 13) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Square.client(over: network))
                } catch {}
            }
        }
    }
#endif

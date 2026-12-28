import Byte
import Square
import Square_Test_Support
import Testing

@Suite struct `Square.API.Laws Tests` {}

extension `Square.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Square.API.Call = .payments(.get(.init(paymentId: "R2B3")))
        let api = Square.API(sending: { request in
            guard request.target.reference == "/v2/payments/R2B3" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [UInt8]("{}".utf8).map(Byte.init(bitPattern:)))
        })

        #expect(try Square.API.router.request(for: call).target.reference == "/v2/payments/R2B3")
        #expect(try Square.API.Laws.reads(call))
        _ = try await Square.Path(api).payment("R2B3").get()
    }
}

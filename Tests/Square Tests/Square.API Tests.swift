import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Square
import Testing

@Suite struct `Square.API Tests` {}

extension `Square.API Tests` {
    private static func api(_ status: IETF.RFC.`9110`.Status, _ reply: Swift::String) -> Square.API {
        Square.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: reply.utf8.map(Byte.init(bitPattern:))) })
    }

    @Test
    func `a payment is read from a reply`() async throws {
        let api = Self.api(.ok, #"{"payment":{"id":"R2B3","status":"COMPLETED","amount_money":{"amount":1000,"currency":"USD"},"created_at":"2021-10-13T19:34:33.524Z"}}"#)
        let reply = try await Square.Path(api).payment("R2B3").get()

        #expect(reply.payment?.value.id == "R2B3")
        #expect(reply.payment?.value.amountMoney?.amount == 1000)
        #expect(reply.payment?.value.createdAt?.text == "2021-10-13T19:34:33.524Z")
    }

    @Test
    func `a refusal gives the errors Square states`() async {
        let api = Self.api(.notFound, #"{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"NOT_FOUND","detail":"Could not find payment with id: R2B3","field":"payment_id"}]}"#)
        await #expect(
            throws: Square.Failure.refused(
                .notFound,
                errors: [.init(category: .invalidRequestError, code: .notFound, detail: "Could not find payment with id: R2B3", field: "payment_id")]
            )
        ) {
            _ = try await Square.Path(api).payment("R2B3").get()
        }
    }
}

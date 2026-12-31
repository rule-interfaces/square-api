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

    @Test
    func `a transport that fails gives unreachable`() async {
        struct Offline: Swift.Error {}
        let api = Square.API(sending: { _ async throws(Offline) -> HTTP.Router.Response in throw Offline() })

        await #expect(throws: Square.Failure.unreachable) {
            _ = try await Square.Path(api).payment("R2B3").get()
        }
    }

    @Test
    func `a reply that cannot be read gives unreadable`() async {
        let api = Self.api(.ok, "Bad Gateway")

        await #expect(throws: Square.Failure.unreadable) {
            _ = try await Square.Path(api).payment("R2B3").get()
        }
    }

    @Test(arguments: [
        ([Square.Error(category: .invalidRequestError, code: .notFound, detail: "no payment", field: "payment_id")], true),
        ([], false),
    ])
    func `a refusal written by a server is read back`(errors: [Square.Error], hasContent: Swift.Bool) throws {
        let failure = Square.Failure.refused(.notFound, errors: errors)
        var response = HTTP.Router.Response(status: .ok)
        try Square.Failure.refusal.serialize(failure, into: &response)

        #expect((response.content != nil) == hasContent)
        #expect(try Square.Failure.refusal.parse(&response) == failure)
    }
}

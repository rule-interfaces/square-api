public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.GiftCards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FromNonce: FromNonce.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.GiftCards.FromNonce.Request.Create) async throws(Square.Failure) -> Square.RetrieveGiftCardFromNonceResponse
        }
    }
}

extension SquareContracts2.GiftCards.FromNonce: HTTP.Interface {}

extension SquareContracts2.GiftCards.FromNonce.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards/from-nonce"
        HTTP.Body.json(SquareContracts2.GiftCards.FromNonce.Request.Create.self)
    }
}

extension SquareContracts2.GiftCards.FromNonce {
    public enum Request {}
}

extension SquareContracts2.GiftCards.FromNonce.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nonce: String

        public init(nonce: String) {
            self.nonce = nonce
        }
    }
}

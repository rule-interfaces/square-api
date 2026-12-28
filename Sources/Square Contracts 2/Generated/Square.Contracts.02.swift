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
    public struct FromGan: FromGan.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.GiftCards.FromGan.Request.Create) async throws(Square.Failure) -> Square.RetrieveGiftCardFromGANResponse
        }
    }
}

extension SquareContracts2.GiftCards.FromGan: HTTP.Interface {}

extension SquareContracts2.GiftCards.FromGan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards/from-gan"
        HTTP.Body.json(SquareContracts2.GiftCards.FromGan.Request.Create.self)
    }
}

extension SquareContracts2.GiftCards.FromGan {
    public enum Request {}
}

extension SquareContracts2.GiftCards.FromGan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var gan: String

        public init(gan: String) {
            self.gan = gan
        }
    }
}

public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GiftCards: GiftCards.Interface, Sendable {
        public protocol Interface {
            var activities: SquareContracts2.GiftCards.Activities { get }
            var fromGan: SquareContracts2.GiftCards.FromGan { get }
            var fromNonce: SquareContracts2.GiftCards.FromNonce { get }
            func list(_ query: SquareContracts2.GiftCards.Request.ListQuery) async throws(Square.Failure) -> Square.ListGiftCardsResponse
            func create(_ request: SquareContracts2.GiftCards.Request.Create) async throws(Square.Failure) -> Square.CreateGiftCardResponse
            func linkCustomer(giftCardId: String, _ request: SquareContracts2.GiftCards.Request.LinkCustomer) async throws(Square.Failure) -> Square.LinkCustomerToGiftCardResponse
            func unlinkCustomer(giftCardId: String, _ request: SquareContracts2.GiftCards.Request.UnlinkCustomer) async throws(Square.Failure) -> Square.UnlinkCustomerFromGiftCardResponse
            func get(giftCardId: String) async throws(Square.Failure) -> Square.RetrieveGiftCardResponse
        }
    }
}

extension SquareContracts2.GiftCards: HTTP.Interface {}

extension SquareContracts2.GiftCards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/gift-cards"
        HTTP.Query.form(SquareContracts2.GiftCards.Request.ListQuery.self)
    }
}

extension SquareContracts2.GiftCards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards"
        HTTP.Body.json(SquareContracts2.GiftCards.Request.Create.self)
    }
}

extension SquareContracts2.GiftCards.LinkCustomer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards"
        \.giftCardId
        "link-customer"
        HTTP.Body.json(SquareContracts2.GiftCards.Request.LinkCustomer.self)
    }
}

extension SquareContracts2.GiftCards.UnlinkCustomer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards"
        \.giftCardId
        "unlink-customer"
        HTTP.Body.json(SquareContracts2.GiftCards.Request.UnlinkCustomer.self)
    }
}

extension SquareContracts2.GiftCards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/gift-cards/activities")
        "v2/gift-cards"
        \.giftCardId
    }
}

extension SquareContracts2.GiftCards {
    public enum Request {}
}

extension SquareContracts2.GiftCards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var state: String?
        public var limit: Int64?
        public var cursor: String?
        public var customerId: String?

        public init(type: String? = nil, state: String? = nil, limit: Int64? = nil, cursor: String? = nil, customerId: String? = nil) {
            self.type = type
            self.state = state
            self.limit = limit
            self.cursor = cursor
            self.customerId = customerId
        }
    }
}

extension SquareContracts2.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var locationId: String
        public var giftCard: Square.GiftCard

        public init(idempotencyKey: String, locationId: String, giftCard: Square.GiftCard) {
            self.idempotencyKey = idempotencyKey
            self.locationId = locationId
            self.giftCard = giftCard
        }
    }
}

extension SquareContracts2.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkCustomer: Hashable, Sendable, JSON.Coded {
        public var customerId: String

        public init(customerId: String) {
            self.customerId = customerId
        }
    }
}

extension SquareContracts2.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkCustomer: Hashable, Sendable, JSON.Coded {
        public var customerId: String

        public init(customerId: String) {
            self.customerId = customerId
        }
    }
}

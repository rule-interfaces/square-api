public import Form
public import Form_Macros
public import HTTP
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

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Cards.Request.ListQuery) async throws(Square.Failure) -> Square.ListCardsResponse
            func create(_ request: SquareContracts1.Cards.Request.Create) async throws(Square.Failure) -> Square.CreateCardResponse
            func get(cardId: String) async throws(Square.Failure) -> Square.RetrieveCardResponse
            func disable(cardId: String) async throws(Square.Failure) -> Square.DisableCardResponse
        }
    }
}

extension SquareContracts1.Cards: HTTP.Interface {}

extension SquareContracts1.Cards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/cards"
        HTTP.Query.form(SquareContracts1.Cards.Request.ListQuery.self)
    }
}

extension SquareContracts1.Cards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/cards"
        HTTP.Body.json(SquareContracts1.Cards.Request.Create.self)
    }
}

extension SquareContracts1.Cards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/cards"
        \.cardId
    }
}

extension SquareContracts1.Cards.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/cards"
        \.cardId
        "disable"
    }
}

extension SquareContracts1.Cards {
    public enum Request {}
}

extension SquareContracts1.Cards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var customerId: String?
        public var includeDisabled: Bool?
        public var referenceId: String?
        public var sortOrder: SquareContracts1.Cards.Request.ListQuery.SortOrder?

        public init(cursor: String? = nil, customerId: String? = nil, includeDisabled: Bool? = nil, referenceId: String? = nil, sortOrder: SquareContracts1.Cards.Request.ListQuery.SortOrder? = nil) {
            self.cursor = cursor
            self.customerId = customerId
            self.includeDisabled = includeDisabled
            self.referenceId = referenceId
            self.sortOrder = sortOrder
        }
    }
}

extension SquareContracts1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var sourceId: String
        public var card: Square.Card
        public var verificationToken: String?

        @inline(never)
        public init(idempotencyKey: String, sourceId: String, card: Square.Card, verificationToken: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.sourceId = sourceId
            self.card = card
            self.verificationToken = verificationToken
        }
    }
}

extension SquareContracts1.Cards.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts1.Cards.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

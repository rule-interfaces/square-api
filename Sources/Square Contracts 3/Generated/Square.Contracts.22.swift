public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Subscriptions.Search.Request.Create) async throws(Square.Failure) -> Square.SearchSubscriptionsResponse
        }
    }
}

extension SquareContracts3.Subscriptions.Search: HTTP.Interface {}

extension SquareContracts3.Subscriptions.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions/search"
        HTTP.Body.json(SquareContracts3.Subscriptions.Search.Request.Create.self)
    }
}

extension SquareContracts3.Subscriptions.Search {
    public enum Request {}
}

extension SquareContracts3.Subscriptions.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var query: Square.SearchSubscriptionsQuery?
        public var include: [String]?

        public init(cursor: String? = nil, limit: Int64? = nil, query: Square.SearchSubscriptionsQuery? = nil, include: [String]? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.query = query
            self.include = include
        }
    }
}

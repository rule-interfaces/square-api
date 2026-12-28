public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Loyalty.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Loyalty.Accounts.Search.Request.Create) async throws(Square.Failure) -> Square.SearchLoyaltyAccountsResponse
        }
    }
}

extension SquareContracts2.Loyalty.Accounts.Search: HTTP.Interface {}

extension SquareContracts2.Loyalty.Accounts.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/accounts/search"
        HTTP.Body.json(SquareContracts2.Loyalty.Accounts.Search.Request.Create.self)
    }
}

extension SquareContracts2.Loyalty.Accounts.Search {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Accounts.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Square.SearchLoyaltyAccountsRequestLoyaltyAccountQuery?
        public var limit: Int64?
        public var cursor: String?

        public init(query: Square.SearchLoyaltyAccountsRequestLoyaltyAccountQuery? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.query = query
            self.limit = limit
            self.cursor = cursor
        }
    }
}

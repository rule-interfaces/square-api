public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Customers.Search.Request.Create) async throws(Square.Failure) -> Square.SearchCustomersResponse
        }
    }
}

extension SquareContracts1.Customers.Search: HTTP.Interface {}

extension SquareContracts1.Customers.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/search"
        HTTP.Body.json(SquareContracts1.Customers.Search.Request.Create.self)
    }
}

extension SquareContracts1.Customers.Search {
    public enum Request {}
}

extension SquareContracts1.Customers.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var query: Square.CustomerQuery?
        public var count: Bool?

        public init(cursor: String? = nil, limit: Int64? = nil, query: Square.CustomerQuery? = nil, count: Bool? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.query = query
            self.count = count
        }
    }
}

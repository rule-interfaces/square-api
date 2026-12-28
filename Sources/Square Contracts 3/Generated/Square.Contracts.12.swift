public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Orders.Search.Request.Create) async throws(Square.Failure) -> Square.SearchOrdersResponse
        }
    }
}

extension SquareContracts3.Orders.Search: HTTP.Interface {}

extension SquareContracts3.Orders.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders/search"
        HTTP.Body.json(SquareContracts3.Orders.Search.Request.Create.self)
    }
}

extension SquareContracts3.Orders.Search {
    public enum Request {}
}

extension SquareContracts3.Orders.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]?
        public var cursor: String?
        public var query: Square.SearchOrdersQuery?
        public var limit: Int64?
        public var returnEntries: Bool?

        public init(locationIds: [String]? = nil, cursor: String? = nil, query: Square.SearchOrdersQuery? = nil, limit: Int64? = nil, returnEntries: Bool? = nil) {
            self.locationIds = locationIds
            self.cursor = cursor
            self.query = query
            self.limit = limit
            self.returnEntries = returnEntries
        }
    }
}

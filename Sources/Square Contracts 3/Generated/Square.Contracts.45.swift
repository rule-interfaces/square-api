public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3.Vendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Vendors.Search.Request.Create) async throws(Square.Failure) -> Square.SearchVendorsResponse
        }
    }
}

extension SquareContracts3.Vendors.Search: HTTP.Interface {}

extension SquareContracts3.Vendors.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vendors/search"
        HTTP.Body.json(SquareContracts3.Vendors.Search.Request.Create.self)
    }
}

extension SquareContracts3.Vendors.Search {
    public enum Request {}
}

extension SquareContracts3.Vendors.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filter: Square.SearchVendorsRequestFilter?
        public var sort: Square.SearchVendorsRequestSort?
        public var cursor: String?

        public init(filter: Square.SearchVendorsRequestFilter? = nil, sort: Square.SearchVendorsRequestSort? = nil, cursor: String? = nil) {
            self.filter = filter
            self.sort = sort
            self.cursor = cursor
        }
    }
}

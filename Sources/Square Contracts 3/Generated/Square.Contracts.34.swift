public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Terminals.Checkouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Terminals.Checkouts.Search.Request.Create) async throws(Square.Failure) -> Square.SearchTerminalCheckoutsResponse
        }
    }
}

extension SquareContracts3.Terminals.Checkouts.Search: HTTP.Interface {}

extension SquareContracts3.Terminals.Checkouts.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/checkouts/search"
        HTTP.Body.json(SquareContracts3.Terminals.Checkouts.Search.Request.Create.self)
    }
}

extension SquareContracts3.Terminals.Checkouts.Search {
    public enum Request {}
}

extension SquareContracts3.Terminals.Checkouts.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Square.TerminalCheckoutQuery?
        public var cursor: String?
        public var limit: Int64?

        public init(query: Square.TerminalCheckoutQuery? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.query = query
            self.cursor = cursor
            self.limit = limit
        }
    }
}

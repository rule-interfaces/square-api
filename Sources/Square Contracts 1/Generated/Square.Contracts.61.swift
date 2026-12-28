public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var disable: SquareContracts1.Events.Disable { get }
            var enable: SquareContracts1.Events.Enable { get }
            var types: SquareContracts1.Events.Types { get }
            func create(_ request: SquareContracts1.Events.Request.Create) async throws(Square.Failure) -> Square.SearchEventsResponse
        }
    }
}

extension SquareContracts1.Events: HTTP.Interface {}

extension SquareContracts1.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/events"
        HTTP.Body.json(SquareContracts1.Events.Request.Create.self)
    }
}

extension SquareContracts1.Events {
    public enum Request {}
}

extension SquareContracts1.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var query: Square.SearchEventsQuery?

        public init(cursor: String? = nil, limit: Int64? = nil, query: Square.SearchEventsQuery? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.query = query
        }
    }
}

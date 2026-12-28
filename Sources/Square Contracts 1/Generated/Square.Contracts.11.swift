public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Bookings.Availability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Bookings.Availability.Search.Request.Create) async throws(Square.Failure) -> Square.SearchAvailabilityResponse
        }
    }
}

extension SquareContracts1.Bookings.Availability.Search: HTTP.Interface {}

extension SquareContracts1.Bookings.Availability.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings/availability/search"
        HTTP.Body.json(SquareContracts1.Bookings.Availability.Search.Request.Create.self)
    }
}

extension SquareContracts1.Bookings.Availability.Search {
    public enum Request {}
}

extension SquareContracts1.Bookings.Availability.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Square.SearchAvailabilityQuery

        public init(query: Square.SearchAvailabilityQuery) {
            self.query = query
        }
    }
}

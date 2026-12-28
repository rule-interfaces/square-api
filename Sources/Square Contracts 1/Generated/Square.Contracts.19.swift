public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Bookings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LocationBookingProfiles: LocationBookingProfiles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Bookings.LocationBookingProfiles.Request.ListQuery) async throws(Square.Failure) -> Square.ListLocationBookingProfilesResponse
            func get(locationId: String) async throws(Square.Failure) -> Square.RetrieveLocationBookingProfileResponse
        }
    }
}

extension SquareContracts1.Bookings.LocationBookingProfiles: HTTP.Interface {}

extension SquareContracts1.Bookings.LocationBookingProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/location-booking-profiles"
        HTTP.Query.form(SquareContracts1.Bookings.LocationBookingProfiles.Request.ListQuery.self)
    }
}

extension SquareContracts1.Bookings.LocationBookingProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/location-booking-profiles"
        \.locationId
    }
}

extension SquareContracts1.Bookings.LocationBookingProfiles {
    public enum Request {}
}

extension SquareContracts1.Bookings.LocationBookingProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

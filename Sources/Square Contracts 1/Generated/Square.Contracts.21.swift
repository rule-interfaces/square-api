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
    public struct TeamMemberBookingProfiles: TeamMemberBookingProfiles.Interface, Sendable {
        public protocol Interface {
            var bulkRetrieve: SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve { get }
            func list(_ query: SquareContracts1.Bookings.TeamMemberBookingProfiles.Request.ListQuery) async throws(Square.Failure) -> Square.ListTeamMemberBookingProfilesResponse
            func get(teamMemberId: String) async throws(Square.Failure) -> Square.RetrieveTeamMemberBookingProfileResponse
        }
    }
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles: HTTP.Interface {}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/team-member-booking-profiles"
        HTTP.Query.form(SquareContracts1.Bookings.TeamMemberBookingProfiles.Request.ListQuery.self)
    }
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/team-member-booking-profiles"
        \.teamMemberId
    }
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles {
    public enum Request {}
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var bookableOnly: Bool?
        public var limit: Int64?
        public var cursor: String?
        public var locationId: String?

        public init(bookableOnly: Bool? = nil, limit: Int64? = nil, cursor: String? = nil, locationId: String? = nil) {
            self.bookableOnly = bookableOnly
            self.limit = limit
            self.cursor = cursor
            self.locationId = locationId
        }
    }
}

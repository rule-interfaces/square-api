public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Bookings.TeamMemberBookingProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkRetrieve: BulkRetrieve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Request.Create) async throws(Square.Failure) -> Square.BulkRetrieveTeamMemberBookingProfilesResponse
        }
    }
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve: HTTP.Interface {}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings/team-member-booking-profiles/bulk-retrieve"
        HTTP.Body.json(SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Request.Create.self)
    }
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve {
    public enum Request {}
}

extension SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamMemberIds: [String]

        public init(teamMemberIds: [String]) {
            self.teamMemberIds = teamMemberIds
        }
    }
}

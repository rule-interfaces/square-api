public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.TeamMembers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkUpdate: BulkUpdate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.TeamMembers.BulkUpdate.Request.Create) async throws(Square.Failure) -> Square.BulkUpdateTeamMembersResponse
        }
    }
}

extension SquareContracts3.TeamMembers.BulkUpdate: HTTP.Interface {}

extension SquareContracts3.TeamMembers.BulkUpdate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team-members/bulk-update"
        HTTP.Body.json(SquareContracts3.TeamMembers.BulkUpdate.Request.Create.self)
    }
}

extension SquareContracts3.TeamMembers.BulkUpdate {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.BulkUpdate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamMembers: [String: Square.UpdateTeamMemberRequest]

        public init(teamMembers: [String: Square.UpdateTeamMemberRequest]) {
            self.teamMembers = teamMembers
        }
    }
}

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
    public struct BulkCreate: BulkCreate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.TeamMembers.BulkCreate.Request.Create) async throws(Square.Failure) -> Square.BulkCreateTeamMembersResponse
        }
    }
}

extension SquareContracts3.TeamMembers.BulkCreate: HTTP.Interface {}

extension SquareContracts3.TeamMembers.BulkCreate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team-members/bulk-create"
        HTTP.Body.json(SquareContracts3.TeamMembers.BulkCreate.Request.Create.self)
    }
}

extension SquareContracts3.TeamMembers.BulkCreate {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.BulkCreate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamMembers: [String: Square.CreateTeamMemberRequest]

        public init(teamMembers: [String: Square.CreateTeamMemberRequest]) {
            self.teamMembers = teamMembers
        }
    }
}

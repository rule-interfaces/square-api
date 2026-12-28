public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamMembers: TeamMembers.Interface, Sendable {
        public protocol Interface {
            var bulkCreate: SquareContracts3.TeamMembers.BulkCreate { get }
            var bulkUpdate: SquareContracts3.TeamMembers.BulkUpdate { get }
            var jobs: SquareContracts3.TeamMembers.Jobs { get }
            var search: SquareContracts3.TeamMembers.Search { get }
            var wageSetting: SquareContracts3.TeamMembers.WageSetting { get }
            func create(_ request: SquareContracts3.TeamMembers.Request.Create) async throws(Square.Failure) -> Square.CreateTeamMemberResponse
            func get(teamMemberId: String) async throws(Square.Failure) -> Square.RetrieveTeamMemberResponse
            func update(teamMemberId: String, _ request: SquareContracts3.TeamMembers.Request.Update) async throws(Square.Failure) -> Square.UpdateTeamMemberResponse
        }
    }
}

extension SquareContracts3.TeamMembers: HTTP.Interface {}

extension SquareContracts3.TeamMembers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team-members"
        HTTP.Body.json(SquareContracts3.TeamMembers.Request.Create.self)
    }
}

extension SquareContracts3.TeamMembers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/team-members/jobs")
        "v2/team-members"
        \.teamMemberId
    }
}

extension SquareContracts3.TeamMembers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/team-members"
        \.teamMemberId
        HTTP.Body.json(SquareContracts3.TeamMembers.Request.Update.self)
    }
}

extension SquareContracts3.TeamMembers {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var teamMember: Square.TeamMember?

        public init(idempotencyKey: String? = nil, teamMember: Square.TeamMember? = nil) {
            self.idempotencyKey = idempotencyKey
            self.teamMember = teamMember
        }
    }
}

extension SquareContracts3.TeamMembers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var teamMember: Square.TeamMember?

        public init(teamMember: Square.TeamMember? = nil) {
            self.teamMember = teamMember
        }
    }
}

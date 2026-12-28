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

extension SquareContracts2.Labor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamMemberWages: TeamMemberWages.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.Labor.TeamMemberWages.Request.ListQuery) async throws(Square.Failure) -> Square.ListTeamMemberWagesResponse
            func get(id: String) async throws(Square.Failure) -> Square.GetTeamMemberWageResponse
        }
    }
}

extension SquareContracts2.Labor.TeamMemberWages: HTTP.Interface {}

extension SquareContracts2.Labor.TeamMemberWages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/team-member-wages"
        HTTP.Query.form(SquareContracts2.Labor.TeamMemberWages.Request.ListQuery.self)
    }
}

extension SquareContracts2.Labor.TeamMemberWages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/team-member-wages"
        \.id
    }
}

extension SquareContracts2.Labor.TeamMemberWages {
    public enum Request {}
}

extension SquareContracts2.Labor.TeamMemberWages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var teamMemberId: String?
        public var limit: Int64?
        public var cursor: String?

        public init(teamMemberId: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.teamMemberId = teamMemberId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

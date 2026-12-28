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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.TeamMembers.Search.Request.Create) async throws(Square.Failure) -> Square.SearchTeamMembersResponse
        }
    }
}

extension SquareContracts3.TeamMembers.Search: HTTP.Interface {}

extension SquareContracts3.TeamMembers.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team-members/search"
        HTTP.Body.json(SquareContracts3.TeamMembers.Search.Request.Create.self)
    }
}

extension SquareContracts3.TeamMembers.Search {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Square.SearchTeamMembersQuery?
        public var limit: Int64?
        public var cursor: String?

        public init(query: Square.SearchTeamMembersQuery? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.query = query
            self.limit = limit
            self.cursor = cursor
        }
    }
}

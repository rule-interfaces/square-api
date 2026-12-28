public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTeamMembersQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.SearchTeamMembersFilter?

        public init(filter: Square.SearchTeamMembersFilter? = nil) {
            self.filter = filter
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTeamMembersResponse: Hashable, Sendable, JSON.Coded {
        public var teamMembers: [Square.TeamMember]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(teamMembers: [Square.TeamMember]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.teamMembers = teamMembers
            self.cursor = cursor
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCreateTeamMembersResponse: Hashable, Sendable, JSON.Coded {
        public var teamMembers: [String: Square.CreateTeamMemberResponse]?
        public var errors: [Square.Error]?

        public init(teamMembers: [String: Square.CreateTeamMemberResponse]? = nil, errors: [Square.Error]? = nil) {
            self.teamMembers = teamMembers
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTeamMemberRequest: Hashable, Sendable, JSON.Coded {
        public var teamMember: Square.TeamMember?

        public init(teamMember: Square.TeamMember? = nil) {
            self.teamMember = teamMember
        }
    }
}

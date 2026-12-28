public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTeamMemberResponse: Hashable, Sendable, JSON.Coded {
        public var teamMember: Square.TeamMember?
        public var errors: [Square.Error]?

        public init(teamMember: Square.TeamMember? = nil, errors: [Square.Error]? = nil) {
            self.teamMember = teamMember
            self.errors = errors
        }
    }
}

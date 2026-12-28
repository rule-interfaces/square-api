public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdateTeamMembersResponse: Hashable, Sendable, JSON.Coded {
        public var teamMembers: [String: Square.UpdateTeamMemberResponse]?
        public var errors: [Square.Error]?

        public init(teamMembers: [String: Square.UpdateTeamMemberResponse]? = nil, errors: [Square.Error]? = nil) {
            self.teamMembers = teamMembers
            self.errors = errors
        }
    }
}

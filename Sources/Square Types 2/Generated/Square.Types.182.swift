public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTeamMemberRequest: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var teamMember: Square.TeamMember?

        public init(idempotencyKey: String? = nil, teamMember: Square.TeamMember? = nil) {
            self.idempotencyKey = idempotencyKey
            self.teamMember = teamMember
        }
    }
}

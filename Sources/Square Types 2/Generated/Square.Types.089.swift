public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateShiftResponse: Hashable, Sendable, JSON.Coded {
        public var shift: Square.Shift?
        public var errors: [Square.Error]?

        public init(shift: Square.Shift? = nil, errors: [Square.Error]? = nil) {
            self.shift = shift
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTeamMemberWagesResponse: Hashable, Sendable, JSON.Coded {
        public var teamMemberWages: [Square.TeamMemberWage]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(teamMemberWages: [Square.TeamMemberWage]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.teamMemberWages = teamMemberWages
            self.cursor = cursor
            self.errors = errors
        }
    }
}

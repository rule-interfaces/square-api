public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTeamMemberWageResponse: Hashable, Sendable, JSON.Coded {
        public var teamMemberWage: Square.TeamMemberWage?
        public var errors: [Square.Error]?

        public init(teamMemberWage: Square.TeamMemberWage? = nil, errors: [Square.Error]? = nil) {
            self.teamMemberWage = teamMemberWage
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimecardQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.TimecardFilter?
        public var sort: Square.TimecardSort?

        public init(filter: Square.TimecardFilter? = nil, sort: Square.TimecardSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

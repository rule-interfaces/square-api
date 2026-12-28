public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTeamMemberBookingProfilesResponse: Hashable, Sendable, JSON.Coded {
        public var teamMemberBookingProfiles: [Square.TeamMemberBookingProfile]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(teamMemberBookingProfiles: [Square.TeamMemberBookingProfile]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.teamMemberBookingProfiles = teamMemberBookingProfiles
            self.cursor = cursor
            self.errors = errors
        }
    }
}

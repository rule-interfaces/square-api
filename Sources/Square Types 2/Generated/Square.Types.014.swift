public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLocationBookingProfileResponse: Hashable, Sendable, JSON.Coded {
        public var locationBookingProfile: Square.LocationBookingProfile?
        public var errors: [Square.Error]?

        public init(locationBookingProfile: Square.LocationBookingProfile? = nil, errors: [Square.Error]? = nil) {
            self.locationBookingProfile = locationBookingProfile
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRetrieveTeamMemberBookingProfilesResponse: Hashable, Sendable, JSON.Coded {
        public var teamMemberBookingProfiles: [String: Square.RetrieveTeamMemberBookingProfileResponse]?
        public var errors: [Square.Error]?

        public init(teamMemberBookingProfiles: [String: Square.RetrieveTeamMemberBookingProfileResponse]? = nil, errors: [Square.Error]? = nil) {
            self.teamMemberBookingProfiles = teamMemberBookingProfiles
            self.errors = errors
        }
    }
}

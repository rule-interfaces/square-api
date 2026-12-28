public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveTeamMemberBookingProfileResponse: Hashable, Sendable, JSON.Coded {
        public var teamMemberBookingProfile: Square.TeamMemberBookingProfile?
        public var errors: [Square.Error]?

        public init(teamMemberBookingProfile: Square.TeamMemberBookingProfile? = nil, errors: [Square.Error]? = nil) {
            self.teamMemberBookingProfile = teamMemberBookingProfile
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBookingsResponse: Hashable, Sendable, JSON.Coded {
        public var bookings: [Square.Booking]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(bookings: [Square.Booking]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.bookings = bookings
            self.cursor = cursor
            self.errors = errors
        }
    }
}

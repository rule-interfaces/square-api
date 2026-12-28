import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct TeamMemberBookingProfiles: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var teamMemberBookingProfiles: Square.Path.Bookings.TeamMemberBookingProfiles { .init(contract: contract) }
}

extension Square.Path.Bookings.TeamMemberBookingProfiles {
    public func list(bookableOnly: Bool? = nil, limit: Int64? = nil, cursor: String? = nil, locationId: String? = nil) async throws(Square.Failure) -> Square.ListTeamMemberBookingProfilesResponse {
        try await self.contract.bookings.teamMemberBookingProfiles.list(
            SquareContracts1.Bookings.TeamMemberBookingProfiles.Request.ListQuery(bookableOnly: bookableOnly, limit: limit, cursor: cursor, locationId: locationId)
        )
    }
}

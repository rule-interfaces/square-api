import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct TeamMemberBookingProfile: Sendable {
        package let contract: SquareContracts.API
        package let teamMemberId: String
    }
}

extension Square.Path.Bookings {
    public func teamMemberBookingProfile(_ teamMemberId: String) -> Square.Path.Bookings.TeamMemberBookingProfile { .init(contract: contract, teamMemberId: teamMemberId) }
}

extension Square.Path.Bookings.TeamMemberBookingProfile {
    public func get() async throws(Square.Failure) -> Square.RetrieveTeamMemberBookingProfileResponse {
        try await self.contract.bookings.teamMemberBookingProfiles.get(teamMemberId: self.teamMemberId)
    }
}

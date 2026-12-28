import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings.TeamMemberBookingProfiles {
    public struct BulkRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings.TeamMemberBookingProfiles {
    public var bulkRetrieve: Square.Path.Bookings.TeamMemberBookingProfiles.BulkRetrieve { .init(contract: contract) }
}

extension Square.Path.Bookings.TeamMemberBookingProfiles.BulkRetrieve {
    public func create(teamMemberIds: [String]) async throws(Square.Failure) -> Square.BulkRetrieveTeamMemberBookingProfilesResponse {
        try await self.contract.bookings.teamMemberBookingProfiles.bulkRetrieve.create(SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Request.Create(teamMemberIds: teamMemberIds))
    }
}

import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct LocationBookingProfiles: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var locationBookingProfiles: Square.Path.Bookings.LocationBookingProfiles { .init(contract: contract) }
}

extension Square.Path.Bookings.LocationBookingProfiles {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListLocationBookingProfilesResponse {
        try await self.contract.bookings.locationBookingProfiles.list(SquareContracts1.Bookings.LocationBookingProfiles.Request.ListQuery(limit: limit, cursor: cursor))
    }
}

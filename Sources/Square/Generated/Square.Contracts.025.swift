import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct LocationBookingProfile: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path.Bookings {
    public func locationBookingProfile(_ locationId: String) -> Square.Path.Bookings.LocationBookingProfile { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.Bookings.LocationBookingProfile {
    public func get() async throws(Square.Failure) -> Square.RetrieveLocationBookingProfileResponse { try await self.contract.bookings.locationBookingProfiles.get(locationId: self.locationId) }
}

import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct BusinessBookingProfile: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var businessBookingProfile: Square.Path.Bookings.BusinessBookingProfile { .init(contract: contract) }
}

extension Square.Path.Bookings.BusinessBookingProfile {
    public func get() async throws(Square.Failure) -> Square.RetrieveBusinessBookingProfileResponse { try await self.contract.bookings.businessBookingProfile.get() }
}

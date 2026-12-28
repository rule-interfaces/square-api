import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Booking {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
        package let bookingId: String
    }
}

extension Square.Path.Booking {
    public var customAttributes: Square.Path.Booking.CustomAttributes { .init(contract: contract, bookingId: bookingId) }
}

extension Square.Path.Booking.CustomAttributes {
    public func list(limit: Int64? = nil, cursor: String? = nil, withDefinitions: Bool? = nil) async throws(Square.Failure) -> Square.ListBookingCustomAttributesResponse {
        try await self.contract.bookings.customAttributes.list(
            bookingId: self.bookingId,
            SquareContracts1.Bookings.CustomAttributes.Request.ListQuery(limit: limit, cursor: cursor, withDefinitions: withDefinitions)
        )
    }
}

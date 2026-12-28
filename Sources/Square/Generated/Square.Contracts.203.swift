import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Booking {
    public struct CustomAttribute: Sendable {
        package let contract: SquareContracts.API
        package let bookingId: String
        package let key: String
    }
}

extension Square.Path.Booking {
    public func customAttribute(_ key: String) -> Square.Path.Booking.CustomAttribute { .init(contract: contract, bookingId: bookingId, key: key) }
}

extension Square.Path.Booking.CustomAttribute {
    public func get(withDefinition: Bool? = nil, version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveBookingCustomAttributeResponse {
        try await self.contract.bookings.customAttributes.get(
            bookingId: self.bookingId,
            key: self.key,
            SquareContracts1.Bookings.CustomAttributes.Request.GetQuery(withDefinition: withDefinition, version: version)
        )
    }

    public func upsert(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpsertBookingCustomAttributeResponse {
        try await self.contract.bookings.customAttributes.upsert(
            bookingId: self.bookingId,
            key: self.key,
            SquareContracts1.Bookings.CustomAttributes.Request.Upsert(customAttribute: customAttribute, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteBookingCustomAttributeResponse {
        try await self.contract.bookings.customAttributes.delete(bookingId: self.bookingId, key: self.key)
    }
}

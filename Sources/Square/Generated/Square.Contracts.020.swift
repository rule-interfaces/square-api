import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings.CustomAttributes {
    public struct BulkUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings.CustomAttributes {
    public var bulkUpsert: Square.Path.Bookings.CustomAttributes.BulkUpsert { .init(contract: contract) }
}

extension Square.Path.Bookings.CustomAttributes.BulkUpsert {
    public func create(values: [String: Square.BookingCustomAttributeUpsertRequest]) async throws(Square.Failure) -> Square.BulkUpsertBookingCustomAttributesResponse {
        try await self.contract.bookings.customAttributes.bulkUpsert.create(SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Request.Create(values: values))
    }
}

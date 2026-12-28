import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Bookings.CustomAttributes {
    public struct BulkDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings.CustomAttributes {
    public var bulkDelete: Square.Path.Bookings.CustomAttributes.BulkDelete { .init(contract: contract) }
}

extension Square.Path.Bookings.CustomAttributes.BulkDelete {
    public func create(values: [String: Square.BookingCustomAttributeDeleteRequest]) async throws(Square.Failure) -> Square.BulkDeleteBookingCustomAttributesResponse {
        try await self.contract.bookings.customAttributes.bulkDelete.create(SquareContracts1.Bookings.CustomAttributes.BulkDelete.Request.Create(values: values))
    }
}

import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings {
    public struct BulkRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var bulkRetrieve: Square.Path.Bookings.BulkRetrieve { .init(contract: contract) }
}

extension Square.Path.Bookings.BulkRetrieve {
    public func create(bookingIds: [String]) async throws(Square.Failure) -> Square.BulkRetrieveBookingsResponse {
        try await self.contract.bookings.bulkRetrieve.create(SquareContracts1.Bookings.BulkRetrieve.Request.Create(bookingIds: bookingIds))
    }
}

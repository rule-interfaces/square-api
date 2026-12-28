import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Booking: Sendable {
        package let contract: SquareContracts.API
        package let bookingId: String
    }
}

extension Square.Path {
    public func booking(_ bookingId: String) -> Square.Path.Booking { .init(contract: contract, bookingId: bookingId) }
}

extension Square.Path.Booking {
    public func get() async throws(Square.Failure) -> Square.RetrieveBookingResponse { try await self.contract.bookings.get(bookingId: self.bookingId) }

    public func update(booking: Square.Booking, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpdateBookingResponse {
        try await self.contract.bookings.update(bookingId: self.bookingId, SquareContracts1.Bookings.Request.Update(booking: booking, idempotencyKey: idempotencyKey))
    }

    public func cancel(idempotencyKey: String? = nil, bookingVersion: Int64? = nil) async throws(Square.Failure) -> Square.CancelBookingResponse {
        try await self.contract.bookings.cancel(bookingId: self.bookingId, SquareContracts1.Bookings.Request.Cancel(idempotencyKey: idempotencyKey, bookingVersion: bookingVersion))
    }
}

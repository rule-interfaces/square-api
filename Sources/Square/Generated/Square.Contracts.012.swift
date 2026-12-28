public import Coder
public import IETF_RFC_3339
import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Bookings: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var bookings: Square.Path.Bookings { .init(contract: contract) }
}

extension Square.Path.Bookings {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        customerId: String? = nil,
        teamMemberId: String? = nil,
        locationId: String? = nil,
        startAtMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startAtMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Square.Failure) -> Square.ListBookingsResponse {
        try await self.contract.bookings.list(
            SquareContracts1.Bookings.Request.ListQuery(
                limit: limit,
                cursor: cursor,
                customerId: customerId,
                teamMemberId: teamMemberId,
                locationId: locationId,
                startAtMin: startAtMin,
                startAtMax: startAtMax
            )
        )
    }

    public func create(booking: Square.Booking, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateBookingResponse {
        try await self.contract.bookings.create(SquareContracts1.Bookings.Request.Create(booking: booking, idempotencyKey: idempotencyKey))
    }
}

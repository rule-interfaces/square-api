import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.CashDrawers.Shift {
    public struct Events: Sendable {
        package let contract: SquareContracts.API
        package let shiftId: String
    }
}

extension Square.Path.CashDrawers.Shift {
    public var events: Square.Path.CashDrawers.Shift.Events { .init(contract: contract, shiftId: shiftId) }
}

extension Square.Path.CashDrawers.Shift.Events {
    public func list(locationId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListCashDrawerShiftEventsResponse {
        try await self.contract.cashDrawers.shifts.events.list(
            shiftId: self.shiftId,
            SquareContracts1.CashDrawers.Shifts.Events.Request.ListQuery(locationId: locationId, limit: limit, cursor: cursor)
        )
    }
}

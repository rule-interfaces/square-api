import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.CashDrawers {
    public struct Shift: Sendable {
        package let contract: SquareContracts.API
        package let shiftId: String
    }
}

extension Square.Path.CashDrawers {
    public func shift(_ shiftId: String) -> Square.Path.CashDrawers.Shift { .init(contract: contract, shiftId: shiftId) }
}

extension Square.Path.CashDrawers.Shift {
    public func get(locationId: String) async throws(Square.Failure) -> Square.RetrieveCashDrawerShiftResponse {
        try await self.contract.cashDrawers.shifts.get(shiftId: self.shiftId, SquareContracts1.CashDrawers.Shifts.Request.GetQuery(locationId: locationId))
    }
}

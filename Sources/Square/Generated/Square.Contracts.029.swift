public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.CashDrawers {
    public struct Shifts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.CashDrawers {
    public var shifts: Square.Path.CashDrawers.Shifts { .init(contract: contract) }
}

extension Square.Path.CashDrawers.Shifts {
    public func list(
        locationId: String,
        sortOrder: SquareContracts1.CashDrawers.Shifts.Request.ListQuery.SortOrder? = nil,
        beginTime: String? = nil,
        endTime: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.ListCashDrawerShiftsResponse {
        try await self.contract.cashDrawers.shifts.list(
            SquareContracts1.CashDrawers.Shifts.Request.ListQuery(locationId: locationId, sortOrder: sortOrder, beginTime: beginTime, endTime: endTime, limit: limit, cursor: cursor)
        )
    }
}

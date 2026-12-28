import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor.Shifts {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor.Shifts {
    public var search: Square.Path.Labor.Shifts.Search { .init(contract: contract) }
}

extension Square.Path.Labor.Shifts.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(query: Square.ShiftQuery? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchShiftsResponse {
        try await self.contract.labor.shifts.search.create(SquareContracts2.Labor.Shifts.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

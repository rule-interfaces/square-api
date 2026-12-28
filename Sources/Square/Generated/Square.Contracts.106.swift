import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor.ScheduledShifts {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor.ScheduledShifts {
    public var search: Square.Path.Labor.ScheduledShifts.Search { .init(contract: contract) }
}

extension Square.Path.Labor.ScheduledShifts.Search {
    public func create(query: Square.ScheduledShiftQuery? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchScheduledShiftsResponse {
        try await self.contract.labor.scheduledShifts.search.create(SquareContracts2.Labor.ScheduledShifts.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor.Timecards {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor.Timecards {
    public var search: Square.Path.Labor.Timecards.Search { .init(contract: contract) }
}

extension Square.Path.Labor.Timecards.Search {
    public func create(query: Square.TimecardQuery? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchTimecardsResponse {
        try await self.contract.labor.timecards.search.create(SquareContracts2.Labor.Timecards.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

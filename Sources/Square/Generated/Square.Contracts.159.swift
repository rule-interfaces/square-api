import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Orders {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var search: Square.Path.Orders.Search { .init(contract: contract) }
}

extension Square.Path.Orders.Search {
    public func create(
        locationIds: [String]? = nil,
        cursor: String? = nil,
        query: Square.SearchOrdersQuery? = nil,
        limit: Int64? = nil,
        returnEntries: Bool? = nil
    ) async throws(Square.Failure) -> Square.SearchOrdersResponse {
        try await self.contract.orders.search.create(SquareContracts3.Orders.Search.Request.Create(locationIds: locationIds, cursor: cursor, query: query, limit: limit, returnEntries: returnEntries))
    }
}

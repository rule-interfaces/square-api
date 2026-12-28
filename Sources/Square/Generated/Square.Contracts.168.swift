import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Subscriptions {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Subscriptions {
    public var search: Square.Path.Subscriptions.Search { .init(contract: contract) }
}

extension Square.Path.Subscriptions.Search {
    public func create(
        cursor: String? = nil,
        limit: Int64? = nil,
        query: Square.SearchSubscriptionsQuery? = nil,
        include: [String]? = nil
    ) async throws(Square.Failure) -> Square.SearchSubscriptionsResponse {
        try await self.contract.subscriptions.search.create(SquareContracts3.Subscriptions.Search.Request.Create(cursor: cursor, limit: limit, query: query, include: include))
    }
}

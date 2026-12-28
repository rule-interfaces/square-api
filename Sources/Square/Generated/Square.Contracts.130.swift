import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty.Events {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty.Events {
    public var search: Square.Path.Loyalty.Events.Search { .init(contract: contract) }
}

extension Square.Path.Loyalty.Events.Search {
    public func create(query: Square.LoyaltyEventQuery? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchLoyaltyEventsResponse {
        try await self.contract.loyalty.events.search.create(SquareContracts2.Loyalty.Events.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

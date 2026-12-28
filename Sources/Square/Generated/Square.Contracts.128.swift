import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty.Accounts {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty.Accounts {
    public var search: Square.Path.Loyalty.Accounts.Search { .init(contract: contract) }
}

extension Square.Path.Loyalty.Accounts.Search {
    public func create(
        query: Square.SearchLoyaltyAccountsRequestLoyaltyAccountQuery? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.SearchLoyaltyAccountsResponse {
        try await self.contract.loyalty.accounts.search.create(SquareContracts2.Loyalty.Accounts.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

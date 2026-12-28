import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Loyalty.Rewards {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty.Rewards {
    public var search: Square.Path.Loyalty.Rewards.Search { .init(contract: contract) }
}

extension Square.Path.Loyalty.Rewards.Search {
    public func create(
        query: Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.SearchLoyaltyRewardsResponse {
        try await self.contract.loyalty.rewards.search.create(SquareContracts2.Loyalty.Rewards.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

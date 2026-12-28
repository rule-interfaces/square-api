import Square_Contracts_2
public import Square_Types
public import Square_Types_1

extension Square.Path.Loyalty {
    public struct Rewards: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty {
    public var rewards: Square.Path.Loyalty.Rewards { .init(contract: contract) }
}

extension Square.Path.Loyalty.Rewards {
    public func create(reward: Square.LoyaltyReward, idempotencyKey: String) async throws(Square.Failure) -> Square.CreateLoyaltyRewardResponse {
        try await self.contract.loyalty.rewards.create(SquareContracts2.Loyalty.Rewards.Request.Create(reward: reward, idempotencyKey: idempotencyKey))
    }
}

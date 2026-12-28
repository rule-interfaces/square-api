import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Loyalty {
    public struct Reward: Sendable {
        package let contract: SquareContracts.API
        package let rewardId: String
    }
}

extension Square.Path.Loyalty {
    public func reward(_ rewardId: String) -> Square.Path.Loyalty.Reward { .init(contract: contract, rewardId: rewardId) }
}

extension Square.Path.Loyalty.Reward {
    public func get() async throws(Square.Failure) -> Square.RetrieveLoyaltyRewardResponse { try await self.contract.loyalty.rewards.get(rewardId: self.rewardId) }

    public func delete() async throws(Square.Failure) -> Square.DeleteLoyaltyRewardResponse { try await self.contract.loyalty.rewards.delete(rewardId: self.rewardId) }

    public func redeem(idempotencyKey: String, locationId: String) async throws(Square.Failure) -> Square.RedeemLoyaltyRewardResponse {
        try await self.contract.loyalty.rewards.redeem(rewardId: self.rewardId, SquareContracts2.Loyalty.Rewards.Request.Redeem(idempotencyKey: idempotencyKey, locationId: locationId))
    }
}

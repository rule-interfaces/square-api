import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Loyalty {
    public struct Account: Sendable {
        package let contract: SquareContracts.API
        package let accountId: String
    }
}

extension Square.Path.Loyalty {
    public func account(_ accountId: String) -> Square.Path.Loyalty.Account { .init(contract: contract, accountId: accountId) }
}

extension Square.Path.Loyalty.Account {
    public func get() async throws(Square.Failure) -> Square.RetrieveLoyaltyAccountResponse { try await self.contract.loyalty.accounts.get(accountId: self.accountId) }

    public func accumulate(accumulatePoints: Square.LoyaltyEventAccumulatePoints, idempotencyKey: String, locationId: String) async throws(Square.Failure) -> Square.AccumulateLoyaltyPointsResponse {
        try await self.contract.loyalty.accounts.accumulate(
            accountId: self.accountId,
            SquareContracts2.Loyalty.Accounts.Request.Accumulate(accumulatePoints: accumulatePoints, idempotencyKey: idempotencyKey, locationId: locationId)
        )
    }

    public func adjust(idempotencyKey: String, adjustPoints: Square.LoyaltyEventAdjustPoints, allowNegativeBalance: Bool? = nil) async throws(Square.Failure) -> Square.AdjustLoyaltyPointsResponse {
        try await self.contract.loyalty.accounts.adjust(
            accountId: self.accountId,
            SquareContracts2.Loyalty.Accounts.Request.Adjust(idempotencyKey: idempotencyKey, adjustPoints: adjustPoints, allowNegativeBalance: allowNegativeBalance)
        )
    }
}

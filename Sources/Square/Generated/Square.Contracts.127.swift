import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty {
    public struct Accounts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty {
    public var accounts: Square.Path.Loyalty.Accounts { .init(contract: contract) }
}

extension Square.Path.Loyalty.Accounts {
    public func create(loyaltyAccount: Square.LoyaltyAccount, idempotencyKey: String) async throws(Square.Failure) -> Square.CreateLoyaltyAccountResponse {
        try await self.contract.loyalty.accounts.create(SquareContracts2.Loyalty.Accounts.Request.Create(loyaltyAccount: loyaltyAccount, idempotencyKey: idempotencyKey))
    }
}

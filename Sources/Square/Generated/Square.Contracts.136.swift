public import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty.Program {
    public struct Promotions: Sendable {
        package let contract: SquareContracts.API
        package let programId: String
    }
}

extension Square.Path.Loyalty.Program {
    public var promotions: Square.Path.Loyalty.Program.Promotions { .init(contract: contract, programId: programId) }
}

extension Square.Path.Loyalty.Program.Promotions {
    public func list(
        status: SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery.Status? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListLoyaltyPromotionsResponse {
        try await self.contract.loyalty.programs.promotions.list(
            programId: self.programId,
            SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery(status: status, cursor: cursor, limit: limit)
        )
    }

    public func create(loyaltyPromotion: Square.LoyaltyPromotion, idempotencyKey: String) async throws(Square.Failure) -> Square.CreateLoyaltyPromotionResponse {
        try await self.contract.loyalty.programs.promotions.create(
            programId: self.programId,
            SquareContracts2.Loyalty.Programs.Promotions.Request.Create(loyaltyPromotion: loyaltyPromotion, idempotencyKey: idempotencyKey)
        )
    }
}

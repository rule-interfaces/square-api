import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty.Program {
    public struct Promotion: Sendable {
        package let contract: SquareContracts.API
        package let programId: String
        package let promotionId: String
    }
}

extension Square.Path.Loyalty.Program {
    public func promotion(_ promotionId: String) -> Square.Path.Loyalty.Program.Promotion { .init(contract: contract, programId: programId, promotionId: promotionId) }
}

extension Square.Path.Loyalty.Program.Promotion {
    public func get() async throws(Square.Failure) -> Square.RetrieveLoyaltyPromotionResponse {
        try await self.contract.loyalty.programs.promotions.get(programId: self.programId, promotionId: self.promotionId)
    }

    public func cancel() async throws(Square.Failure) -> Square.CancelLoyaltyPromotionResponse {
        try await self.contract.loyalty.programs.promotions.cancel(programId: self.programId, promotionId: self.promotionId)
    }
}

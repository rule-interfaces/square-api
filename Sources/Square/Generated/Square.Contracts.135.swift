import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Loyalty {
    public struct Program: Sendable {
        package let contract: SquareContracts.API
        package let programId: String
    }
}

extension Square.Path.Loyalty {
    public func program(_ programId: String) -> Square.Path.Loyalty.Program { .init(contract: contract, programId: programId) }
}

extension Square.Path.Loyalty.Program {
    public func get() async throws(Square.Failure) -> Square.RetrieveLoyaltyProgramResponse { try await self.contract.loyalty.programs.get(programId: self.programId) }

    public func calculate(orderId: String? = nil, transactionAmountMoney: Square.Money? = nil, loyaltyAccountId: String? = nil) async throws(Square.Failure) -> Square.CalculateLoyaltyPointsResponse {
        try await self.contract.loyalty.programs.calculate(
            programId: self.programId,
            SquareContracts2.Loyalty.Programs.Request.Calculate(orderId: orderId, transactionAmountMoney: transactionAmountMoney, loyaltyAccountId: loyaltyAccountId)
        )
    }
}

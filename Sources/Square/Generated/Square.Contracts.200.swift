import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path {
    public struct BankAccount: Sendable {
        package let contract: SquareContracts.API
        package let bankAccountId: String
    }
}

extension Square.Path {
    public func bankAccount(_ bankAccountId: String) -> Square.Path.BankAccount { .init(contract: contract, bankAccountId: bankAccountId) }
}

extension Square.Path.BankAccount {
    public func get() async throws(Square.Failure) -> Square.GetBankAccountResponse { try await self.contract.bankAccounts.get(bankAccountId: self.bankAccountId) }

    public func disable() async throws(Square.Failure) -> Square.DisableBankAccountResponse { try await self.contract.bankAccounts.disable(bankAccountId: self.bankAccountId) }
}

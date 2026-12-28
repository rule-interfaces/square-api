import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.BankAccounts {
    public struct V1BankAccount: Sendable {
        package let contract: SquareContracts.API
        package let v1BankAccountId: String
    }
}

extension Square.Path.BankAccounts {
    public func v1BankAccount(_ v1BankAccountId: String) -> Square.Path.BankAccounts.V1BankAccount { .init(contract: contract, v1BankAccountId: v1BankAccountId) }
}

extension Square.Path.BankAccounts.V1BankAccount {
    public func get() async throws(Square.Failure) -> Square.GetBankAccountByV1IdResponse { try await self.contract.bankAccounts.byV1Id.get(v1BankAccountId: self.v1BankAccountId) }
}

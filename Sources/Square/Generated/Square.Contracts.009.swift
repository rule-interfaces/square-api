import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct BankAccounts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var bankAccounts: Square.Path.BankAccounts { .init(contract: contract) }
}

extension Square.Path.BankAccounts {
    public func list(cursor: String? = nil, limit: Int64? = nil, locationId: String? = nil, customerId: String? = nil) async throws(Square.Failure) -> Square.ListBankAccountsResponse {
        try await self.contract.bankAccounts.list(SquareContracts1.BankAccounts.Request.ListQuery(cursor: cursor, limit: limit, locationId: locationId, customerId: customerId))
    }

    public func create(idempotencyKey: String, sourceId: String, customerId: String? = nil) async throws(Square.Failure) -> Square.CreateBankAccountResponse {
        try await self.contract.bankAccounts.create(SquareContracts1.BankAccounts.Request.Create(idempotencyKey: idempotencyKey, sourceId: sourceId, customerId: customerId))
    }
}

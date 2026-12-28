public import Square_Types

extension Square.Path.BankAccounts {
    public struct ByV1Id: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.BankAccounts {
    public var byV1Id: Square.Path.BankAccounts.ByV1Id { .init(contract: contract) }
}

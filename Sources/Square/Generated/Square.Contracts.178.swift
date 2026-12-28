import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Checkouts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals {
    public var checkouts: Square.Path.Terminals.Checkouts { .init(contract: contract) }
}

extension Square.Path.Terminals.Checkouts {
    public func create(idempotencyKey: String, checkout: Square.TerminalCheckout) async throws(Square.Failure) -> Square.CreateTerminalCheckoutResponse {
        try await self.contract.terminals.checkouts.create(SquareContracts3.Terminals.Checkouts.Request.Create(idempotencyKey: idempotencyKey, checkout: checkout))
    }
}

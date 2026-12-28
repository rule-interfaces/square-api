import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Actions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals {
    public var actions: Square.Path.Terminals.Actions { .init(contract: contract) }
}

extension Square.Path.Terminals.Actions {
    public func create(idempotencyKey: String, action: Square.TerminalAction) async throws(Square.Failure) -> Square.CreateTerminalActionResponse {
        try await self.contract.terminals.actions.create(SquareContracts3.Terminals.Actions.Request.Create(idempotencyKey: idempotencyKey, action: action))
    }
}

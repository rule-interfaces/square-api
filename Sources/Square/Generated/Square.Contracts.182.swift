import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Action: Sendable {
        package let contract: SquareContracts.API
        package let actionId: String
    }
}

extension Square.Path.Terminals {
    public func action(_ actionId: String) -> Square.Path.Terminals.Action { .init(contract: contract, actionId: actionId) }
}

extension Square.Path.Terminals.Action {
    public func get() async throws(Square.Failure) -> Square.GetTerminalActionResponse { try await self.contract.terminals.actions.get(actionId: self.actionId) }

    public func cancel() async throws(Square.Failure) -> Square.CancelTerminalActionResponse { try await self.contract.terminals.actions.cancel(actionId: self.actionId) }

    public func dismiss() async throws(Square.Failure) -> Square.DismissTerminalActionResponse { try await self.contract.terminals.actions.dismiss(actionId: self.actionId) }
}

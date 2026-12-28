import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Refund: Sendable {
        package let contract: SquareContracts.API
        package let terminalRefundId: String
    }
}

extension Square.Path.Terminals {
    public func refund(_ terminalRefundId: String) -> Square.Path.Terminals.Refund { .init(contract: contract, terminalRefundId: terminalRefundId) }
}

extension Square.Path.Terminals.Refund {
    public func get() async throws(Square.Failure) -> Square.GetTerminalRefundResponse { try await self.contract.terminals.refunds.get(terminalRefundId: self.terminalRefundId) }

    public func cancel() async throws(Square.Failure) -> Square.CancelTerminalRefundResponse { try await self.contract.terminals.refunds.cancel(terminalRefundId: self.terminalRefundId) }

    public func dismiss() async throws(Square.Failure) -> Square.DismissTerminalRefundResponse { try await self.contract.terminals.refunds.dismiss(terminalRefundId: self.terminalRefundId) }
}

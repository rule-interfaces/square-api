import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Refunds: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals {
    public var refunds: Square.Path.Terminals.Refunds { .init(contract: contract) }
}

extension Square.Path.Terminals.Refunds {
    public func create(idempotencyKey: String, refund: Square.TerminalRefund? = nil) async throws(Square.Failure) -> Square.CreateTerminalRefundResponse {
        try await self.contract.terminals.refunds.create(SquareContracts3.Terminals.Refunds.Request.Create(idempotencyKey: idempotencyKey, refund: refund))
    }
}

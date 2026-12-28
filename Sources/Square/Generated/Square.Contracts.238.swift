import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Refund: Sendable {
        package let contract: SquareContracts.API
        package let refundId: String
    }
}

extension Square.Path {
    public func refund(_ refundId: String) -> Square.Path.Refund { .init(contract: contract, refundId: refundId) }
}

extension Square.Path.Refund {
    public func get() async throws(Square.Failure) -> Square.GetPaymentRefundResponse { try await self.contract.refunds.get(refundId: self.refundId) }
}

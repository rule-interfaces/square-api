import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Payment: Sendable {
        package let contract: SquareContracts.API
        package let paymentId: String
    }
}

extension Square.Path {
    public func payment(_ paymentId: String) -> Square.Path.Payment { .init(contract: contract, paymentId: paymentId) }
}

extension Square.Path.Payment {
    public func get() async throws(Square.Failure) -> Square.GetPaymentResponse { try await self.contract.payments.get(paymentId: self.paymentId) }

    public func update(idempotencyKey: String, payment: Square.Indirect<Square.Payment>? = nil) async throws(Square.Failure) -> Square.UpdatePaymentResponse {
        try await self.contract.payments.update(paymentId: self.paymentId, SquareContracts3.Payments.Request.Update(idempotencyKey: idempotencyKey, payment: payment))
    }

    public func cancel() async throws(Square.Failure) -> Square.CancelPaymentResponse { try await self.contract.payments.cancelPaymentId(paymentId: self.paymentId) }

    public func complete(versionToken: String? = nil) async throws(Square.Failure) -> Square.CompletePaymentResponse {
        try await self.contract.payments.complete(paymentId: self.paymentId, SquareContracts3.Payments.Request.Complete(versionToken: versionToken))
    }
}

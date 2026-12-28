import Square_Contracts_3
public import Square_Types
public import Square_Types_1

extension Square.Path.Payments {
    public struct Cancel: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Payments {
    public var cancel: Square.Path.Payments.Cancel { .init(contract: contract) }
}

extension Square.Path.Payments.Cancel {
    public func create(idempotencyKey: String) async throws(Square.Failure) -> Square.CancelPaymentByIdempotencyKeyResponse {
        try await self.contract.payments.cancel.create(SquareContracts3.Payments.Cancel.Request.Create(idempotencyKey: idempotencyKey))
    }
}

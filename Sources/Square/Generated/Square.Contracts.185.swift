import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct TransferOrders: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var transferOrders: Square.Path.TransferOrders { .init(contract: contract) }
}

extension Square.Path.TransferOrders {
    public func create(idempotencyKey: String, transferOrder: Square.CreateTransferOrderData) async throws(Square.Failure) -> Square.CreateTransferOrderResponse {
        try await self.contract.transferOrders.create(SquareContracts3.TransferOrders.Request.Create(idempotencyKey: idempotencyKey, transferOrder: transferOrder))
    }
}

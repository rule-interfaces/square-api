import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct TransferOrder: Sendable {
        package let contract: SquareContracts.API
        package let transferOrderId: String
    }
}

extension Square.Path {
    public func transferOrder(_ transferOrderId: String) -> Square.Path.TransferOrder { .init(contract: contract, transferOrderId: transferOrderId) }
}

extension Square.Path.TransferOrder {
    public func get() async throws(Square.Failure) -> Square.RetrieveTransferOrderResponse { try await self.contract.transferOrders.get(transferOrderId: self.transferOrderId) }

    public func update(idempotencyKey: String, transferOrder: Square.UpdateTransferOrderData, version: Int64? = nil) async throws(Square.Failure) -> Square.UpdateTransferOrderResponse {
        try await self.contract.transferOrders.update(
            transferOrderId: self.transferOrderId,
            SquareContracts3.TransferOrders.Request.Update(idempotencyKey: idempotencyKey, transferOrder: transferOrder, version: version)
        )
    }

    public func delete(version: Int64? = nil) async throws(Square.Failure) -> Square.DeleteTransferOrderResponse {
        try await self.contract.transferOrders.delete(transferOrderId: self.transferOrderId, SquareContracts3.TransferOrders.Request.DeleteQuery(version: version))
    }

    public func cancel(idempotencyKey: String, version: Int64? = nil) async throws(Square.Failure) -> Square.CancelTransferOrderResponse {
        try await self.contract.transferOrders.cancel(transferOrderId: self.transferOrderId, SquareContracts3.TransferOrders.Request.Cancel(idempotencyKey: idempotencyKey, version: version))
    }

    public func receive(idempotencyKey: String, receipt: Square.TransferOrderGoodsReceipt, version: Int64? = nil) async throws(Square.Failure) -> Square.ReceiveTransferOrderResponse {
        try await self.contract.transferOrders.receive(
            transferOrderId: self.transferOrderId,
            SquareContracts3.TransferOrders.Request.Receive(idempotencyKey: idempotencyKey, receipt: receipt, version: version)
        )
    }

    public func start(idempotencyKey: String, version: Int64? = nil) async throws(Square.Failure) -> Square.StartTransferOrderResponse {
        try await self.contract.transferOrders.start(transferOrderId: self.transferOrderId, SquareContracts3.TransferOrders.Request.Start(idempotencyKey: idempotencyKey, version: version))
    }
}

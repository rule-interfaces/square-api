import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Order: Sendable {
        package let contract: SquareContracts.API
        package let orderId: String
    }
}

extension Square.Path {
    public func order(_ orderId: String) -> Square.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Square.Path.Order {
    public func get() async throws(Square.Failure) -> Square.RetrieveOrderResponse { try await self.contract.orders.get(orderId: self.orderId) }

    public func update(order: Square.Order? = nil, fieldsToClear: [String]? = nil, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpdateOrderResponse {
        try await self.contract.orders.update(orderId: self.orderId, SquareContracts3.Orders.Request.Update(order: order, fieldsToClear: fieldsToClear, idempotencyKey: idempotencyKey))
    }

    public func pay(idempotencyKey: String, orderVersion: Int64? = nil, paymentIds: [String]? = nil) async throws(Square.Failure) -> Square.PayOrderResponse {
        try await self.contract.orders.pay(orderId: self.orderId, SquareContracts3.Orders.Request.Pay(idempotencyKey: idempotencyKey, orderVersion: orderVersion, paymentIds: paymentIds))
    }
}

import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Orders: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var orders: Square.Path.Orders { .init(contract: contract) }
}

extension Square.Path.Orders {
    public func create(order: Square.Order? = nil, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateOrderResponse {
        try await self.contract.orders.create(SquareContracts3.Orders.Request.Create(order: order, idempotencyKey: idempotencyKey))
    }
}

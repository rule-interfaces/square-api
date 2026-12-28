import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Orders {
    public struct Clone: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var clone: Square.Path.Orders.Clone { .init(contract: contract) }
}

extension Square.Path.Orders.Clone {
    public func create(orderId: String, version: Int64? = nil, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CloneOrderResponse {
        try await self.contract.orders.clone.create(SquareContracts3.Orders.Clone.Request.Create(orderId: orderId, version: version, idempotencyKey: idempotencyKey))
    }
}

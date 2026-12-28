import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Orders {
    public struct Calculate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var calculate: Square.Path.Orders.Calculate { .init(contract: contract) }
}

extension Square.Path.Orders.Calculate {
    public func create(order: Square.Order, proposedRewards: [Square.OrderReward]? = nil) async throws(Square.Failure) -> Square.CalculateOrderResponse {
        try await self.contract.orders.calculate.create(SquareContracts3.Orders.Calculate.Request.Create(order: order, proposedRewards: proposedRewards))
    }
}

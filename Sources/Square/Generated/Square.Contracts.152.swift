import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Orders {
    public struct BatchRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var batchRetrieve: Square.Path.Orders.BatchRetrieve { .init(contract: contract) }
}

extension Square.Path.Orders.BatchRetrieve {
    public func create(orderIds: [String], locationId: String? = nil) async throws(Square.Failure) -> Square.BatchRetrieveOrdersResponse {
        try await self.contract.orders.batchRetrieve.create(SquareContracts3.Orders.BatchRetrieve.Request.Create(orderIds: orderIds, locationId: locationId))
    }
}

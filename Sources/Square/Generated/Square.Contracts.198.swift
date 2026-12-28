public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.V1Location {
    public struct Orders: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path.V1Location {
    public var orders: Square.Path.V1Location.Orders { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.V1Location.Orders {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(order: SquareContracts1.V1.Orders.Request.ListQuery.Order? = nil, limit: Int64? = nil, batchToken: String? = nil) async throws(Square.Failure) -> [Square.V1Order] {
        try await self.contract.v1.orders.list(locationId: self.locationId, SquareContracts1.V1.Orders.Request.ListQuery(order: order, limit: limit, batchToken: batchToken))
    }
}

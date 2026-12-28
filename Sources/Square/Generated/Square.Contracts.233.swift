public import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Order {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
        package let orderId: String
    }
}

extension Square.Path.Order {
    public var customAttributes: Square.Path.Order.CustomAttributes { .init(contract: contract, orderId: orderId) }
}

extension Square.Path.Order.CustomAttributes {
    public func list(
        visibilityFilter: SquareContracts3.Orders.CustomAttributes.Request.ListQuery.VisibilityFilter? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        withDefinitions: Bool? = nil
    ) async throws(Square.Failure) -> Square.ListOrderCustomAttributesResponse {
        try await self.contract.orders.customAttributes.list(
            orderId: self.orderId,
            SquareContracts3.Orders.CustomAttributes.Request.ListQuery(visibilityFilter: visibilityFilter, cursor: cursor, limit: limit, withDefinitions: withDefinitions)
        )
    }
}

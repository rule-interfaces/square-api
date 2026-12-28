public import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Orders {
    public struct CustomAttributeDefinitions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var customAttributeDefinitions: Square.Path.Orders.CustomAttributeDefinitions { .init(contract: contract) }
}

extension Square.Path.Orders.CustomAttributeDefinitions {
    public func list(
        visibilityFilter: SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListOrderCustomAttributeDefinitionsResponse {
        try await self.contract.orders.customAttributeDefinitions.list(
            SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery(visibilityFilter: visibilityFilter, cursor: cursor, limit: limit)
        )
    }

    public func create(customAttributeDefinition: Square.CustomAttributeDefinition, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateOrderCustomAttributeDefinitionResponse {
        try await self.contract.orders.customAttributeDefinitions.create(
            SquareContracts3.Orders.CustomAttributeDefinitions.Request.Create(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }
}

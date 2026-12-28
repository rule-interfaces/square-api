import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Orders {
    public struct CustomAttributeDefinition: Sendable {
        package let contract: SquareContracts.API
        package let key: String
    }
}

extension Square.Path.Orders {
    public func customAttributeDefinition(_ key: String) -> Square.Path.Orders.CustomAttributeDefinition { .init(contract: contract, key: key) }
}

extension Square.Path.Orders.CustomAttributeDefinition {
    public func get(version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveOrderCustomAttributeDefinitionResponse {
        try await self.contract.orders.customAttributeDefinitions.get(key: self.key, SquareContracts3.Orders.CustomAttributeDefinitions.Request.GetQuery(version: version))
    }

    public func update(customAttributeDefinition: Square.CustomAttributeDefinition, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpdateOrderCustomAttributeDefinitionResponse {
        try await self.contract.orders.customAttributeDefinitions.update(
            key: self.key,
            SquareContracts3.Orders.CustomAttributeDefinitions.Request.Update(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteOrderCustomAttributeDefinitionResponse { try await self.contract.orders.customAttributeDefinitions.delete(key: self.key) }
}

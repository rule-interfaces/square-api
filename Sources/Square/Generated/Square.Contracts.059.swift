import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct CustomAttributeDefinition: Sendable {
        package let contract: SquareContracts.API
        package let key: String
    }
}

extension Square.Path.Customers {
    public func customAttributeDefinition(_ key: String) -> Square.Path.Customers.CustomAttributeDefinition { .init(contract: contract, key: key) }
}

extension Square.Path.Customers.CustomAttributeDefinition {
    public func get(version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveCustomerCustomAttributeDefinitionResponse {
        try await self.contract.customers.customAttributeDefinitions.get(key: self.key, SquareContracts1.Customers.CustomAttributeDefinitions.Request.GetQuery(version: version))
    }

    public func update(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.UpdateCustomerCustomAttributeDefinitionResponse {
        try await self.contract.customers.customAttributeDefinitions.update(
            key: self.key,
            SquareContracts1.Customers.CustomAttributeDefinitions.Request.Update(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteCustomerCustomAttributeDefinitionResponse { try await self.contract.customers.customAttributeDefinitions.delete(key: self.key) }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Locations {
    public struct CustomAttributeDefinition: Sendable {
        package let contract: SquareContracts.API
        package let key: String
    }
}

extension Square.Path.Locations {
    public func customAttributeDefinition(_ key: String) -> Square.Path.Locations.CustomAttributeDefinition { .init(contract: contract, key: key) }
}

extension Square.Path.Locations.CustomAttributeDefinition {
    public func get(version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveLocationCustomAttributeDefinitionResponse {
        try await self.contract.locations.customAttributeDefinitions.get(key: self.key, SquareContracts2.Locations.CustomAttributeDefinitions.Request.GetQuery(version: version))
    }

    public func update(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.UpdateLocationCustomAttributeDefinitionResponse {
        try await self.contract.locations.customAttributeDefinitions.update(
            key: self.key,
            SquareContracts2.Locations.CustomAttributeDefinitions.Request.Update(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteLocationCustomAttributeDefinitionResponse { try await self.contract.locations.customAttributeDefinitions.delete(key: self.key) }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Merchants {
    public struct CustomAttributeDefinition: Sendable {
        package let contract: SquareContracts.API
        package let key: String
    }
}

extension Square.Path.Merchants {
    public func customAttributeDefinition(_ key: String) -> Square.Path.Merchants.CustomAttributeDefinition { .init(contract: contract, key: key) }
}

extension Square.Path.Merchants.CustomAttributeDefinition {
    public func get(version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveMerchantCustomAttributeDefinitionResponse {
        try await self.contract.merchants.customAttributeDefinitions.get(key: self.key, SquareContracts2.Merchants.CustomAttributeDefinitions.Request.GetQuery(version: version))
    }

    public func update(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.UpdateMerchantCustomAttributeDefinitionResponse {
        try await self.contract.merchants.customAttributeDefinitions.update(
            key: self.key,
            SquareContracts2.Merchants.CustomAttributeDefinitions.Request.Update(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteMerchantCustomAttributeDefinitionResponse { try await self.contract.merchants.customAttributeDefinitions.delete(key: self.key) }
}

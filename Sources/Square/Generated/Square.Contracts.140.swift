public import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Merchants {
    public struct CustomAttributeDefinitions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Merchants {
    public var customAttributeDefinitions: Square.Path.Merchants.CustomAttributeDefinitions { .init(contract: contract) }
}

extension Square.Path.Merchants.CustomAttributeDefinitions {
    public func list(
        visibilityFilter: SquareContracts2.Merchants.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.ListMerchantCustomAttributeDefinitionsResponse {
        try await self.contract.merchants.customAttributeDefinitions.list(
            SquareContracts2.Merchants.CustomAttributeDefinitions.Request.ListQuery(visibilityFilter: visibilityFilter, limit: limit, cursor: cursor)
        )
    }

    public func create(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.CreateMerchantCustomAttributeDefinitionResponse {
        try await self.contract.merchants.customAttributeDefinitions.create(
            SquareContracts2.Merchants.CustomAttributeDefinitions.Request.Create(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }
}

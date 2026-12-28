public import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Locations {
    public struct CustomAttributeDefinitions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Locations {
    public var customAttributeDefinitions: Square.Path.Locations.CustomAttributeDefinitions { .init(contract: contract) }
}

extension Square.Path.Locations.CustomAttributeDefinitions {
    public func list(
        visibilityFilter: SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.ListLocationCustomAttributeDefinitionsResponse {
        try await self.contract.locations.customAttributeDefinitions.list(
            SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery(visibilityFilter: visibilityFilter, limit: limit, cursor: cursor)
        )
    }

    public func create(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.CreateLocationCustomAttributeDefinitionResponse {
        try await self.contract.locations.customAttributeDefinitions.create(
            SquareContracts2.Locations.CustomAttributeDefinitions.Request.Create(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }
}

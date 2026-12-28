import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct CustomAttributeDefinitions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var customAttributeDefinitions: Square.Path.Customers.CustomAttributeDefinitions { .init(contract: contract) }
}

extension Square.Path.Customers.CustomAttributeDefinitions {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListCustomerCustomAttributeDefinitionsResponse {
        try await self.contract.customers.customAttributeDefinitions.list(SquareContracts1.Customers.CustomAttributeDefinitions.Request.ListQuery(limit: limit, cursor: cursor))
    }

    public func create(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.CreateCustomerCustomAttributeDefinitionResponse {
        try await self.contract.customers.customAttributeDefinitions.create(
            SquareContracts1.Customers.CustomAttributeDefinitions.Request.Create(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }
}

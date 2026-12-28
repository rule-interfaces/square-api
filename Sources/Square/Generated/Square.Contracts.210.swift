import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customer {
    public struct CustomAttribute: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
        package let key: String
    }
}

extension Square.Path.Customer {
    public func customAttribute(_ key: String) -> Square.Path.Customer.CustomAttribute { .init(contract: contract, customerId: customerId, key: key) }
}

extension Square.Path.Customer.CustomAttribute {
    public func get(withDefinition: Bool? = nil, version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveCustomerCustomAttributeResponse {
        try await self.contract.customers.customAttributes.get(
            customerId: self.customerId,
            key: self.key,
            SquareContracts1.Customers.CustomAttributes.Request.GetQuery(withDefinition: withDefinition, version: version)
        )
    }

    public func upsert(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpsertCustomerCustomAttributeResponse {
        try await self.contract.customers.customAttributes.upsert(
            customerId: self.customerId,
            key: self.key,
            SquareContracts1.Customers.CustomAttributes.Request.Upsert(customAttribute: customAttribute, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteCustomerCustomAttributeResponse {
        try await self.contract.customers.customAttributes.delete(customerId: self.customerId, key: self.key)
    }
}

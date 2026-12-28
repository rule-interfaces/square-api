import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers.CustomAttributes {
    public struct BulkUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers.CustomAttributes {
    public var bulkUpsert: Square.Path.Customers.CustomAttributes.BulkUpsert { .init(contract: contract) }
}

extension Square.Path.Customers.CustomAttributes.BulkUpsert {
    public func create(
        values: [String: Square.BulkUpsertCustomerCustomAttributesRequestCustomerCustomAttributeUpsertRequest]
    ) async throws(Square.Failure) -> Square.BulkUpsertCustomerCustomAttributesResponse {
        try await self.contract.customers.customAttributes.bulkUpsert.create(SquareContracts1.Customers.CustomAttributes.BulkUpsert.Request.Create(values: values))
    }
}

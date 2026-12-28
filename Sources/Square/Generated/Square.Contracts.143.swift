import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Merchants.CustomAttributes {
    public struct BulkUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Merchants.CustomAttributes {
    public var bulkUpsert: Square.Path.Merchants.CustomAttributes.BulkUpsert { .init(contract: contract) }
}

extension Square.Path.Merchants.CustomAttributes.BulkUpsert {
    public func create(
        values: [String: Square.BulkUpsertMerchantCustomAttributesRequestMerchantCustomAttributeUpsertRequest]
    ) async throws(Square.Failure) -> Square.BulkUpsertMerchantCustomAttributesResponse {
        try await self.contract.merchants.customAttributes.bulkUpsert.create(SquareContracts2.Merchants.CustomAttributes.BulkUpsert.Request.Create(values: values))
    }
}

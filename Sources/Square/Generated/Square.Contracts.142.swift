import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Merchants.CustomAttributes {
    public struct BulkDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Merchants.CustomAttributes {
    public var bulkDelete: Square.Path.Merchants.CustomAttributes.BulkDelete { .init(contract: contract) }
}

extension Square.Path.Merchants.CustomAttributes.BulkDelete {
    public func create(
        values: [String: Square.BulkDeleteMerchantCustomAttributesRequestMerchantCustomAttributeDeleteRequest]
    ) async throws(Square.Failure) -> Square.BulkDeleteMerchantCustomAttributesResponse {
        try await self.contract.merchants.customAttributes.bulkDelete.create(SquareContracts2.Merchants.CustomAttributes.BulkDelete.Request.Create(values: values))
    }
}

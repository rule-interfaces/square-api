import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Merchant {
    public struct CustomAttribute: Sendable {
        package let contract: SquareContracts.API
        package let merchantId: String
        package let key: String
    }
}

extension Square.Path.Merchant {
    public func customAttribute(_ key: String) -> Square.Path.Merchant.CustomAttribute { .init(contract: contract, merchantId: merchantId, key: key) }
}

extension Square.Path.Merchant.CustomAttribute {
    public func get(withDefinition: Bool? = nil, version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveMerchantCustomAttributeResponse {
        try await self.contract.merchants.customAttributes.get(
            merchantId: self.merchantId,
            key: self.key,
            SquareContracts2.Merchants.CustomAttributes.Request.GetQuery(withDefinition: withDefinition, version: version)
        )
    }

    public func upsert(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpsertMerchantCustomAttributeResponse {
        try await self.contract.merchants.customAttributes.upsert(
            merchantId: self.merchantId,
            key: self.key,
            SquareContracts2.Merchants.CustomAttributes.Request.Upsert(customAttribute: customAttribute, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteMerchantCustomAttributeResponse {
        try await self.contract.merchants.customAttributes.delete(merchantId: self.merchantId, key: self.key)
    }
}

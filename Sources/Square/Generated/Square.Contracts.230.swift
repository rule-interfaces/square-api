public import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Merchant {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
        package let merchantId: String
    }
}

extension Square.Path.Merchant {
    public var customAttributes: Square.Path.Merchant.CustomAttributes { .init(contract: contract, merchantId: merchantId) }
}

extension Square.Path.Merchant.CustomAttributes {
    public func list(
        visibilityFilter: SquareContracts2.Merchants.CustomAttributes.Request.ListQuery.VisibilityFilter? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        withDefinitions: Bool? = nil
    ) async throws(Square.Failure) -> Square.ListMerchantCustomAttributesResponse {
        try await self.contract.merchants.customAttributes.list(
            merchantId: self.merchantId,
            SquareContracts2.Merchants.CustomAttributes.Request.ListQuery(visibilityFilter: visibilityFilter, limit: limit, cursor: cursor, withDefinitions: withDefinitions)
        )
    }
}

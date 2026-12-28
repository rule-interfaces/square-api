public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertMerchantCustomAttributesRequestMerchantCustomAttributeUpsertRequest: Hashable, Sendable, JSON.Coded {
        public var merchantId: String
        public var customAttribute: Square.CustomAttribute
        public var idempotencyKey: String?

        public init(merchantId: String, customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) {
            self.merchantId = merchantId
            self.customAttribute = customAttribute
            self.idempotencyKey = idempotencyKey
        }
    }
}

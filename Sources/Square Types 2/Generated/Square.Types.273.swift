public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertMerchantCustomAttributesResponseMerchantCustomAttributeUpsertResponse: Hashable, Sendable, JSON.Coded {
        public var merchantId: String?
        public var customAttribute: Square.CustomAttribute?
        public var errors: [Square.Error]?

        public init(merchantId: String? = nil, customAttribute: Square.CustomAttribute? = nil, errors: [Square.Error]? = nil) {
            self.merchantId = merchantId
            self.customAttribute = customAttribute
            self.errors = errors
        }
    }
}

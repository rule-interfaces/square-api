public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertCustomerCustomAttributesRequestCustomerCustomAttributeUpsertRequest: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var customAttribute: Square.CustomAttribute
        public var idempotencyKey: String?

        public init(customerId: String, customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) {
            self.customerId = customerId
            self.customAttribute = customAttribute
            self.idempotencyKey = idempotencyKey
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertOrderCustomAttributesRequestUpsertCustomAttribute: Hashable, Sendable, JSON.Coded {
        public var customAttribute: Square.CustomAttribute
        public var orderId: String
        public var idempotencyKey: String?

        public init(customAttribute: Square.CustomAttribute, orderId: String, idempotencyKey: String? = nil) {
            self.customAttribute = customAttribute
            self.orderId = orderId
            self.idempotencyKey = idempotencyKey
        }
    }
}

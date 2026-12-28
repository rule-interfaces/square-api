public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertLocationCustomAttributesRequestLocationCustomAttributeUpsertRequest: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var customAttribute: Square.CustomAttribute
        public var idempotencyKey: String?

        public init(locationId: String, customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) {
            self.locationId = locationId
            self.customAttribute = customAttribute
            self.idempotencyKey = idempotencyKey
        }
    }
}

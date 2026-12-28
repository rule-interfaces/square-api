public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertLocationCustomAttributesResponseLocationCustomAttributeUpsertResponse: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var customAttribute: Square.CustomAttribute?
        public var errors: [Square.Error]?

        public init(locationId: String? = nil, customAttribute: Square.CustomAttribute? = nil, errors: [Square.Error]? = nil) {
            self.locationId = locationId
            self.customAttribute = customAttribute
            self.errors = errors
        }
    }
}

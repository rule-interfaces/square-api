public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteLocationCustomAttributesResponseLocationCustomAttributeDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var errors: [Square.Error]?

        public init(locationId: String? = nil, errors: [Square.Error]? = nil) {
            self.locationId = locationId
            self.errors = errors
        }
    }
}

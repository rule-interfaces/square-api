public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteLocationCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BulkDeleteLocationCustomAttributesResponseLocationCustomAttributeDeleteResponse]
        public var errors: [Square.Error]?

        public init(values: [String: Square.BulkDeleteLocationCustomAttributesResponseLocationCustomAttributeDeleteResponse], errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertCustomerCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BulkUpsertCustomerCustomAttributesResponseCustomerCustomAttributeUpsertResponse]?
        public var errors: [Square.Error]?

        public init(values: [String: Square.BulkUpsertCustomerCustomAttributesResponseCustomerCustomAttributeUpsertResponse]? = nil, errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

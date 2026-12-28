public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertOrderCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.UpsertOrderCustomAttributeResponse]
        public var errors: [Square.Error]?

        public init(values: [String: Square.UpsertOrderCustomAttributeResponse], errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

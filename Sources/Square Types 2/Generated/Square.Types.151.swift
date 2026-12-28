public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteOrderCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.DeleteOrderCustomAttributeResponse]
        public var errors: [Square.Error]?

        public init(values: [String: Square.DeleteOrderCustomAttributeResponse], errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

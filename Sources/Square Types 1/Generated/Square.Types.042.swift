public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteLocationCustomAttributesRequestLocationCustomAttributeDeleteRequest: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLocationCustomAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

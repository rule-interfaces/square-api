public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteOrderCustomAttributesRequestDeleteCustomAttribute: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var key: String?

        public init(orderId: String, key: String? = nil) {
            self.orderId = orderId
            self.key = key
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrderCustomAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

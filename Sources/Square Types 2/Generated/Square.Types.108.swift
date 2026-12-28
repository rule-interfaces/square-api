public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLocationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var location: Square.Location?

        @inline(never)
        public init(errors: [Square.Error]? = nil, location: Square.Location? = nil) {
            self.errors = errors
            self.location = location
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderRequest: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order?
        public var idempotencyKey: String?

        @inline(never)
        public init(order: Square.Order? = nil, idempotencyKey: String? = nil) {
            self.order = order
            self.idempotencyKey = idempotencyKey
        }
    }
}

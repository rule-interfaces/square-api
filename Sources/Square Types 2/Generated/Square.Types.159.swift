public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order?
        public var errors: [Square.Error]?

        @inline(never)
        public init(order: Square.Order? = nil, errors: [Square.Error]? = nil) {
            self.order = order
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order?
        public var errors: [Square.Error]?

        @inline(never)
        public init(order: Square.Order? = nil, errors: [Square.Error]? = nil) {
            self.order = order
            self.errors = errors
        }
    }
}

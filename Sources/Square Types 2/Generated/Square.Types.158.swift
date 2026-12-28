public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orderEntries: [Square.OrderEntry]?
        public var orders: [Square.Order]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(orderEntries: [Square.OrderEntry]? = nil, orders: [Square.Order]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.orderEntries = orderEntries
            self.orders = orders
            self.cursor = cursor
            self.errors = errors
        }
    }
}

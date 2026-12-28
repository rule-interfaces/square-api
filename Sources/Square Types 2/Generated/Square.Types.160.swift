public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayOrderResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var order: Square.Order?

        @inline(never)
        public init(errors: [Square.Error]? = nil, order: Square.Order? = nil) {
            self.errors = errors
            self.order = order
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaymentsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var payments: [Square.Payment]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, payments: [Square.Payment]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.payments = payments
            self.cursor = cursor
        }
    }
}

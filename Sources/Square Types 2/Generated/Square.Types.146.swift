public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePaymentLinkResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var paymentLink: Square.PaymentLink?

        @inline(never)
        public init(errors: [Square.Error]? = nil, paymentLink: Square.PaymentLink? = nil) {
            self.errors = errors
            self.paymentLink = paymentLink
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRetrieveOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [Square.Order]?
        public var errors: [Square.Error]?

        public init(orders: [Square.Order]? = nil, errors: [Square.Error]? = nil) {
            self.orders = orders
            self.errors = errors
        }
    }
}

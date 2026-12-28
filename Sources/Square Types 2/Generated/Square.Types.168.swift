public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var refund: Square.PaymentRefund?

        @inline(never)
        public init(errors: [Square.Error]? = nil, refund: Square.PaymentRefund? = nil) {
            self.errors = errors
            self.refund = refund
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPaymentRefundResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var refund: Square.PaymentRefund?

        @inline(never)
        public init(errors: [Square.Error]? = nil, refund: Square.PaymentRefund? = nil) {
            self.errors = errors
            self.refund = refund
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPayoutResponse: Hashable, Sendable, JSON.Coded {
        public var payout: Square.Payout?
        public var errors: [Square.Error]?

        public init(payout: Square.Payout? = nil, errors: [Square.Error]? = nil) {
            self.payout = payout
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaymentRefundsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var refunds: [Square.PaymentRefund]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, refunds: [Square.PaymentRefund]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.refunds = refunds
            self.cursor = cursor
        }
    }
}

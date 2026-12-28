public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityThirdPartyFeeRefundDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var refundId: String?

        public init(paymentId: String? = nil, refundId: String? = nil) {
            self.paymentId = paymentId
            self.refundId = refundId
        }
    }
}

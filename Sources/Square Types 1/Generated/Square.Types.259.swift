public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityAppFeeRefundDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var refundId: String?
        public var locationId: String?

        public init(paymentId: String? = nil, refundId: String? = nil, locationId: String? = nil) {
            self.paymentId = paymentId
            self.refundId = refundId
            self.locationId = locationId
        }
    }
}

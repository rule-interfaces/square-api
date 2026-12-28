public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityAppFeeRevenueDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var locationId: String?

        public init(paymentId: String? = nil, locationId: String? = nil) {
            self.paymentId = paymentId
            self.locationId = locationId
        }
    }
}

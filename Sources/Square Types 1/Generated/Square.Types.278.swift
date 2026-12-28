public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityTaxOnFeeDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var taxRateDescription: String?

        public init(paymentId: String? = nil, taxRateDescription: String? = nil) {
            self.paymentId = paymentId
            self.taxRateDescription = taxRateDescription
        }
    }
}

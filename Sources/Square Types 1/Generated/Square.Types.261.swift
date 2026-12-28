public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityAutomaticSavingsReversedDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var payoutId: String?

        public init(paymentId: String? = nil, payoutId: String? = nil) {
            self.paymentId = paymentId
            self.payoutId = payoutId
        }
    }
}

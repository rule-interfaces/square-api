public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityDepositFeeReversedDetail: Hashable, Sendable, JSON.Coded {
        public var payoutId: String?

        public init(payoutId: String? = nil) {
            self.payoutId = payoutId
        }
    }
}

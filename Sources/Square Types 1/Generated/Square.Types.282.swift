public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivitySquarePayrollTransferReversedDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?

        public init(paymentId: String? = nil) {
            self.paymentId = paymentId
        }
    }
}

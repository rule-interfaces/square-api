public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentBalanceActivityOpenDisputeDetail: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?
        public var disputeId: String?

        public init(paymentId: String? = nil, disputeId: String? = nil) {
            self.paymentId = paymentId
            self.disputeId = disputeId
        }
    }
}

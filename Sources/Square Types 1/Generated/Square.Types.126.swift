public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityRefund: Hashable, Sendable, JSON.Coded {
        public var redeemActivityId: String?
        public var amountMoney: Square.Money?
        public var referenceId: String?
        public var paymentId: String?

        public init(redeemActivityId: String? = nil, amountMoney: Square.Money? = nil, referenceId: String? = nil, paymentId: String? = nil) {
            self.redeemActivityId = redeemActivityId
            self.amountMoney = amountMoney
            self.referenceId = referenceId
            self.paymentId = paymentId
        }
    }
}

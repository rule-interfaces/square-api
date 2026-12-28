public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityUnlinkedActivityRefund: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var referenceId: String?
        public var paymentId: String?

        public init(amountMoney: Square.Money, referenceId: String? = nil, paymentId: String? = nil) {
            self.amountMoney = amountMoney
            self.referenceId = referenceId
            self.paymentId = paymentId
        }
    }
}

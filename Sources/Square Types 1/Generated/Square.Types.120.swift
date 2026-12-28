public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityActivate: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money?
        public var orderId: String?
        public var lineItemUid: String?
        public var referenceId: String?
        public var buyerPaymentInstrumentIds: [String]?

        public init(amountMoney: Square.Money? = nil, orderId: String? = nil, lineItemUid: String? = nil, referenceId: String? = nil, buyerPaymentInstrumentIds: [String]? = nil) {
            self.amountMoney = amountMoney
            self.orderId = orderId
            self.lineItemUid = lineItemUid
            self.referenceId = referenceId
            self.buyerPaymentInstrumentIds = buyerPaymentInstrumentIds
        }
    }
}

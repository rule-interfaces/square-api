public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceAcceptedPaymentMethods: Hashable, Sendable, JSON.Coded {
        public var card: Bool?
        public var squareGiftCard: Bool?
        public var bankAccount: Bool?
        public var buyNowPayLater: Bool?
        public var cashAppPay: Bool?

        public init(card: Bool? = nil, squareGiftCard: Bool? = nil, bankAccount: Bool? = nil, buyNowPayLater: Bool? = nil, cashAppPay: Bool? = nil) {
            self.card = card
            self.squareGiftCard = squareGiftCard
            self.bankAccount = bankAccount
            self.buyNowPayLater = buyNowPayLater
            self.cashAppPay = cashAppPay
        }
    }
}

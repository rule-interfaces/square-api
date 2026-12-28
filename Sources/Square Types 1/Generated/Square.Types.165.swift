public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptedPaymentMethods: Hashable, Sendable, JSON.Coded {
        public var applePay: Bool?
        public var googlePay: Bool?
        public var cashAppPay: Bool?
        public var afterpayClearpay: Bool?
        public var bankAccount: Bool?

        public init(applePay: Bool? = nil, googlePay: Bool? = nil, cashAppPay: Bool? = nil, afterpayClearpay: Bool? = nil, bankAccount: Bool? = nil) {
            self.applePay = applePay
            self.googlePay = googlePay
            self.cashAppPay = cashAppPay
            self.afterpayClearpay = afterpayClearpay
            self.bankAccount = bankAccount
        }
    }
}

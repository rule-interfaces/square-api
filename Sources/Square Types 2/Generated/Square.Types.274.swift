public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutMerchantSettingsPaymentMethods: Hashable, Sendable, JSON.Coded {
        public var applePay: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod?
        public var googlePay: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod?
        public var cashApp: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod?
        public var bankAccount: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod?
        public var afterpayClearpay: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpay?

        public init(
            applePay: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod? = nil,
            googlePay: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod? = nil,
            cashApp: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod? = nil,
            bankAccount: Square.CheckoutMerchantSettingsPaymentMethodsPaymentMethod? = nil,
            afterpayClearpay: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpay? = nil
        ) {
            self.applePay = applePay
            self.googlePay = googlePay
            self.cashApp = cashApp
            self.bankAccount = bankAccount
            self.afterpayClearpay = afterpayClearpay
        }
    }
}

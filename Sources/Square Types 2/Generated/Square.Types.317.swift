public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutMerchantSettingsPaymentMethodsAfterpayClearpay: Hashable, Sendable, JSON.Coded {
        public var orderEligibilityRange: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpayEligibilityRange?
        public var itemEligibilityRange: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpayEligibilityRange?
        public var enabled: Bool?

        public init(
            orderEligibilityRange: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpayEligibilityRange? = nil,
            itemEligibilityRange: Square.CheckoutMerchantSettingsPaymentMethodsAfterpayClearpayEligibilityRange? = nil,
            enabled: Bool? = nil
        ) {
            self.orderEligibilityRange = orderEligibilityRange
            self.itemEligibilityRange = itemEligibilityRange
            self.enabled = enabled
        }
    }
}

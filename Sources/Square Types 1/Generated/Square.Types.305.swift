public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutMerchantSettingsPaymentMethodsAfterpayClearpayEligibilityRange: Hashable, Sendable, JSON.Coded {
        public var min: Square.Money
        public var max: Square.Money

        public init(min: Square.Money, max: Square.Money) {
            self.min = min
            self.max = max
        }
    }
}

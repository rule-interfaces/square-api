public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPricingOptions: Hashable, Sendable, JSON.Coded {
        public var autoApplyDiscounts: Bool?
        public var autoApplyTaxes: Bool?

        public init(autoApplyDiscounts: Bool? = nil, autoApplyTaxes: Bool? = nil) {
            self.autoApplyDiscounts = autoApplyDiscounts
            self.autoApplyTaxes = autoApplyTaxes
        }
    }
}

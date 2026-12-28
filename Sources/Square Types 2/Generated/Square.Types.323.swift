public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPricingBlocklists: Hashable, Sendable, JSON.Coded {
        public var blockedDiscounts: [Square.OrderLineItemPricingBlocklistsBlockedDiscount]?
        public var blockedTaxes: [Square.OrderLineItemPricingBlocklistsBlockedTax]?
        public var blockedServiceCharges: [Square.OrderLineItemPricingBlocklistsBlockedServiceCharge]?

        public init(
            blockedDiscounts: [Square.OrderLineItemPricingBlocklistsBlockedDiscount]? = nil,
            blockedTaxes: [Square.OrderLineItemPricingBlocklistsBlockedTax]? = nil,
            blockedServiceCharges: [Square.OrderLineItemPricingBlocklistsBlockedServiceCharge]? = nil
        ) {
            self.blockedDiscounts = blockedDiscounts
            self.blockedTaxes = blockedTaxes
            self.blockedServiceCharges = blockedServiceCharges
        }
    }
}

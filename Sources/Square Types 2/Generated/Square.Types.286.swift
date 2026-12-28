public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinkRelatedResources: Hashable, Sendable, JSON.Coded {
        public var orders: [Square.Order]?
        public var subscriptionPlans: [Square.CatalogObject]?

        public init(orders: [Square.Order]? = nil, subscriptionPlans: [Square.CatalogObject]? = nil) {
            self.orders = orders
            self.subscriptionPlans = subscriptionPlans
        }
    }
}

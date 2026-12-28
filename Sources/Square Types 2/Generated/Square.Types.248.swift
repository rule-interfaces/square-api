public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogSubscriptionPlan: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var phases: [Square.SubscriptionPhase]?
        public var subscriptionPlanVariations: [Square.CatalogObject]?
        public var eligibleItemIds: [String]?
        public var eligibleCategoryIds: [String]?
        public var allItems: Bool?

        public init(
            name: String,
            phases: [Square.SubscriptionPhase]? = nil,
            subscriptionPlanVariations: [Square.CatalogObject]? = nil,
            eligibleItemIds: [String]? = nil,
            eligibleCategoryIds: [String]? = nil,
            allItems: Bool? = nil
        ) {
            self.name = name
            self.phases = phases
            self.subscriptionPlanVariations = subscriptionPlanVariations
            self.eligibleItemIds = eligibleItemIds
            self.eligibleCategoryIds = eligibleCategoryIds
            self.allItems = allItems
        }
    }
}

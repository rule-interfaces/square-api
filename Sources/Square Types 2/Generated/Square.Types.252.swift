public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogSubscriptionPlanVariation: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var phases: [Square.SubscriptionPhase]
        public var subscriptionPlanId: String?
        public var monthlyBillingAnchorDate: Int64?
        public var canProrate: Bool?
        public var successorPlanVariationId: String?

        public init(
            name: String,
            phases: [Square.SubscriptionPhase],
            subscriptionPlanId: String? = nil,
            monthlyBillingAnchorDate: Int64? = nil,
            canProrate: Bool? = nil,
            successorPlanVariationId: String? = nil
        ) {
            self.name = name
            self.phases = phases
            self.subscriptionPlanId = subscriptionPlanId
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.canProrate = canProrate
            self.successorPlanVariationId = successorPlanVariationId
        }
    }
}

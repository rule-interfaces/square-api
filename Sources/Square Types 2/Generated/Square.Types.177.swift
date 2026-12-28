public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeBillingAnchorDateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscription: Square.Subscription?
        public var actions: [Square.SubscriptionAction]?

        public init(errors: [Square.Error]? = nil, subscription: Square.Subscription? = nil, actions: [Square.SubscriptionAction]? = nil) {
            self.errors = errors
            self.subscription = subscription
            self.actions = actions
        }
    }
}

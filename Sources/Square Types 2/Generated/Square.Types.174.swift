public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscription: Square.Subscription?

        public init(errors: [Square.Error]? = nil, subscription: Square.Subscription? = nil) {
            self.errors = errors
            self.subscription = subscription
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscription: Square.Subscription?

        public init(errors: [Square.Error]? = nil, subscription: Square.Subscription? = nil) {
            self.errors = errors
            self.subscription = subscription
        }
    }
}

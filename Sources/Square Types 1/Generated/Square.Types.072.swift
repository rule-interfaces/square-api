public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhookSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscription: Square.WebhookSubscription?

        public init(errors: [Square.Error]? = nil, subscription: Square.WebhookSubscription? = nil) {
            self.errors = errors
            self.subscription = subscription
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteWebhookSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

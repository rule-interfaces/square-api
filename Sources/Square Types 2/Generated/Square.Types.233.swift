public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveWebhookSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscription: Square.WebhookSubscription?

        public init(errors: [Square.Error]? = nil, subscription: Square.WebhookSubscription? = nil) {
            self.errors = errors
            self.subscription = subscription
        }
    }
}

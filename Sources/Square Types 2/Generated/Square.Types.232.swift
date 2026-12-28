public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscriptions: [Square.WebhookSubscription]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, subscriptions: [Square.WebhookSubscription]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.subscriptions = subscriptions
            self.cursor = cursor
        }
    }
}

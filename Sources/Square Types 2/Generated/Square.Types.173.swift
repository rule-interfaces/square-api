public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSubscriptionEventsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscriptionEvents: [Square.SubscriptionEvent]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, subscriptionEvents: [Square.SubscriptionEvent]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.subscriptionEvents = subscriptionEvents
            self.cursor = cursor
        }
    }
}

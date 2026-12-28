public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestWebhookSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var subscriptionTestResult: Square.SubscriptionTestResult?

        public init(errors: [Square.Error]? = nil, subscriptionTestResult: Square.SubscriptionTestResult? = nil) {
            self.errors = errors
            self.subscriptionTestResult = subscriptionTestResult
        }
    }
}

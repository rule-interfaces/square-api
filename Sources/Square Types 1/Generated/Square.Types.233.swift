public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventLoyaltyAccountFilter: Hashable, Sendable, JSON.Coded {
        public var loyaltyAccountId: String

        public init(loyaltyAccountId: String) {
            self.loyaltyAccountId = loyaltyAccountId
        }
    }
}

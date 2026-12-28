public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLoyaltyRewardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var reward: Square.LoyaltyReward?

        public init(errors: [Square.Error]? = nil, reward: Square.LoyaltyReward? = nil) {
            self.errors = errors
            self.reward = reward
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLoyaltyRewardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

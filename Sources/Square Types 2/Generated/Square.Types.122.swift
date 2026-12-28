public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLoyaltyRewardResponse: Hashable, Sendable, JSON.Coded {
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
    public struct RedeemLoyaltyRewardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var event: Square.LoyaltyEvent?

        public init(errors: [Square.Error]? = nil, event: Square.LoyaltyEvent? = nil) {
            self.errors = errors
            self.event = event
        }
    }
}

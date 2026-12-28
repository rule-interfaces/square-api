public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLoyaltyProgramResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var program: Square.LoyaltyProgram?

        public init(errors: [Square.Error]? = nil, program: Square.LoyaltyProgram? = nil) {
            self.errors = errors
            self.program = program
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLoyaltyRewardsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var rewards: [Square.LoyaltyReward]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, rewards: [Square.LoyaltyReward]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.rewards = rewards
            self.cursor = cursor
        }
    }
}

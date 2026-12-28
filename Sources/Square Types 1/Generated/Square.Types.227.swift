public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventCreateReward: Hashable, Sendable, JSON.Coded {
        public var loyaltyProgramId: String
        public var points: Int64
        public var rewardId: String?

        public init(loyaltyProgramId: String, points: Int64, rewardId: String? = nil) {
            self.loyaltyProgramId = loyaltyProgramId
            self.points = points
            self.rewardId = rewardId
        }
    }
}

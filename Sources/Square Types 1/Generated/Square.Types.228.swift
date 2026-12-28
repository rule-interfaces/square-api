public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventRedeemReward: Hashable, Sendable, JSON.Coded {
        public var loyaltyProgramId: String
        public var rewardId: String?
        public var orderId: String?

        public init(loyaltyProgramId: String, rewardId: String? = nil, orderId: String? = nil) {
            self.loyaltyProgramId = loyaltyProgramId
            self.rewardId = rewardId
            self.orderId = orderId
        }
    }
}

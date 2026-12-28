public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventAccumulatePromotionPoints: Hashable, Sendable, JSON.Coded {
        public var points: Int64
        public var orderId: String
        public var loyaltyProgramId: String?
        public var loyaltyPromotionId: String?

        public init(points: Int64, orderId: String, loyaltyProgramId: String? = nil, loyaltyPromotionId: String? = nil) {
            self.points = points
            self.orderId = orderId
            self.loyaltyProgramId = loyaltyProgramId
            self.loyaltyPromotionId = loyaltyPromotionId
        }
    }
}

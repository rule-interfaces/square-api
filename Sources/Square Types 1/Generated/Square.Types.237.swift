public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyPromotionIncentivePointsMultiplierData: Hashable, Sendable, JSON.Coded {
        public var pointsMultiplier: Int64?
        public var multiplier: String?

        public init(pointsMultiplier: Int64? = nil, multiplier: String? = nil) {
            self.pointsMultiplier = pointsMultiplier
            self.multiplier = multiplier
        }
    }
}

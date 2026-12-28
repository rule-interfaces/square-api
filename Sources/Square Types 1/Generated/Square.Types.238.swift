public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyPromotionIncentivePointsAdditionData: Hashable, Sendable, JSON.Coded {
        public var pointsAddition: Int64

        public init(pointsAddition: Int64) {
            self.pointsAddition = pointsAddition
        }
    }
}

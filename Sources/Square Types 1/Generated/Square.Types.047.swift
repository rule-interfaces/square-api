public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateLoyaltyPointsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var points: Int64?
        public var promotionPoints: Int64?

        public init(errors: [Square.Error]? = nil, points: Int64? = nil, promotionPoints: Int64? = nil) {
            self.errors = errors
            self.points = points
            self.promotionPoints = promotionPoints
        }
    }
}

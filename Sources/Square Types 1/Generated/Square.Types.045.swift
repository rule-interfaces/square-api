public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventAdjustPoints: Hashable, Sendable, JSON.Coded {
        public var points: Int64
        public var loyaltyProgramId: String?
        public var reason: String?

        public init(points: Int64, loyaltyProgramId: String? = nil, reason: String? = nil) {
            self.points = points
            self.loyaltyProgramId = loyaltyProgramId
            self.reason = reason
        }
    }
}

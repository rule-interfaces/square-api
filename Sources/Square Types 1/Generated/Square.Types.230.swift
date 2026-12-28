public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventExpirePoints: Hashable, Sendable, JSON.Coded {
        public var loyaltyProgramId: String
        public var points: Int64

        public init(loyaltyProgramId: String, points: Int64) {
            self.loyaltyProgramId = loyaltyProgramId
            self.points = points
        }
    }
}

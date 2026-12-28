public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventAccumulatePoints: Hashable, Sendable, JSON.Coded {
        public var loyaltyProgramId: String?
        public var points: Int64?
        public var orderId: String?

        public init(loyaltyProgramId: String? = nil, points: Int64? = nil, orderId: String? = nil) {
            self.loyaltyProgramId = loyaltyProgramId
            self.points = points
            self.orderId = orderId
        }
    }
}

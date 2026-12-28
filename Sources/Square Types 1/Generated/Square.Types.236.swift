public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventOrderFilter: Hashable, Sendable, JSON.Coded {
        public var orderId: String

        public init(orderId: String) {
            self.orderId = orderId
        }
    }
}

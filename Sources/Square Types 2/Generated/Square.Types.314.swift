public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventDateTimeFilter: Hashable, Sendable, JSON.Coded {
        public var createdAt: Square.TimeRange

        public init(createdAt: Square.TimeRange) {
            self.createdAt = createdAt
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersDateTimeFilter: Hashable, Sendable, JSON.Coded {
        public var createdAt: Square.TimeRange?
        public var updatedAt: Square.TimeRange?
        public var closedAt: Square.TimeRange?

        public init(createdAt: Square.TimeRange? = nil, updatedAt: Square.TimeRange? = nil, closedAt: Square.TimeRange? = nil) {
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.closedAt = closedAt
        }
    }
}

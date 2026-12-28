public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerCustomAttributeFilter: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var filter: Square.CustomerCustomAttributeFilterValue?
        public var updatedAt: Square.TimeRange?

        public init(key: String, filter: Square.CustomerCustomAttributeFilterValue? = nil, updatedAt: Square.TimeRange? = nil) {
            self.key = key
            self.filter = filter
            self.updatedAt = updatedAt
        }
    }
}

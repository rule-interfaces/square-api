public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRetrieveInventoryCountsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var counts: [Square.InventoryCount]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, counts: [Square.InventoryCount]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.counts = counts
            self.cursor = cursor
        }
    }
}

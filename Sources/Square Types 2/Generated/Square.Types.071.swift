public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchChangeInventoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var counts: [Square.InventoryCount]?
        public var changes: [Square.InventoryChange]?

        public init(errors: [Square.Error]? = nil, counts: [Square.InventoryCount]? = nil, changes: [Square.InventoryChange]? = nil) {
            self.errors = errors
            self.counts = counts
            self.changes = changes
        }
    }
}

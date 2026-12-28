public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveInventoryChangesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var changes: [Square.InventoryChange]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, changes: [Square.InventoryChange]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.changes = changes
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveInventoryPhysicalCountResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var count: Square.InventoryPhysicalCount?

        public init(errors: [Square.Error]? = nil, count: Square.InventoryPhysicalCount? = nil) {
            self.errors = errors
            self.count = count
        }
    }
}

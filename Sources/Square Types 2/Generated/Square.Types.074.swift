public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveInventoryCountResponse: Hashable, Sendable, JSON.Coded {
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

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.InvoiceFilter
        public var sort: Square.InvoiceSort?

        public init(filter: Square.InvoiceFilter, sort: Square.InvoiceSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

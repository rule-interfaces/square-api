public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.CustomerFilter?
        public var sort: Square.CustomerSort?

        public init(filter: Square.CustomerFilter? = nil, sort: Square.CustomerSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCustomersResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var customers: [Square.Customer]?
        public var cursor: String?
        public var count: Int64?

        public init(errors: [Square.Error]? = nil, customers: [Square.Customer]? = nil, cursor: String? = nil, count: Int64? = nil) {
            self.errors = errors
            self.customers = customers
            self.cursor = cursor
            self.count = count
        }
    }
}

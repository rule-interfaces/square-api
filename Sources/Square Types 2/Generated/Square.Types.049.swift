public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomerCardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var card: Square.Card?

        @inline(never)
        public init(errors: [Square.Error]? = nil, card: Square.Card? = nil) {
            self.errors = errors
            self.card = card
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomersResponse: Hashable, Sendable, JSON.Coded {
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

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var invoices: [Square.Invoice]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(invoices: [Square.Invoice]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.invoices = invoices
            self.cursor = cursor
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var invoices: [Square.Invoice]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(invoices: [Square.Invoice]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.invoices = invoices
            self.cursor = cursor
            self.errors = errors
        }
    }
}

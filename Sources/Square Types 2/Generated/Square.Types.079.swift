public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var invoice: Square.Invoice?
        public var errors: [Square.Error]?

        @inline(never)
        public init(invoice: Square.Invoice? = nil, errors: [Square.Error]? = nil) {
            self.invoice = invoice
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBreakTypesResponse: Hashable, Sendable, JSON.Coded {
        public var breakTypes: [Square.BreakType]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(breakTypes: [Square.BreakType]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.breakTypes = breakTypes
            self.cursor = cursor
            self.errors = errors
        }
    }
}

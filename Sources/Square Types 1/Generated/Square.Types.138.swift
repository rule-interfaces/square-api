public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceSort: Hashable, Sendable, JSON.Coded {
        public let field: Square.InvoiceSort.Field
        public var order: Square.InvoiceSort.Order?

        public init(order: Square.InvoiceSort.Order? = nil) {
            self.order = order
            self.field = .invoiceSortDate
        }

        private init(field: Square.InvoiceSort.Field, order: Square.InvoiceSort.Order?) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.InvoiceSort.Field {
    public var description: String { rawValue }
}

extension Square.InvoiceSort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESC": .desc
            case "ASC": .asc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desc: "DESC"
        case .asc: "ASC"
        case .other(let value): value
        }
    }
}

extension Square.InvoiceSort {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoiceSortDate = "INVOICE_SORT_DATE"
    }
}

extension Square.InvoiceSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

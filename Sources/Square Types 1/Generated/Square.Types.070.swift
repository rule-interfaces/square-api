public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVendorsRequestSort: Hashable, Sendable, JSON.Coded {
        public var field: Square.SearchVendorsRequestSort.Field?
        public var order: Square.SearchVendorsRequestSort.Order?

        public init(field: Square.SearchVendorsRequestSort.Field? = nil, order: Square.SearchVendorsRequestSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.SearchVendorsRequestSort.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NAME": .name
            case "CREATED_AT": .createdAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "NAME"
        case .createdAt: "CREATED_AT"
        case .other(let value): value
        }
    }
}

extension Square.SearchVendorsRequestSort.Order {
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

extension Square.SearchVendorsRequestSort {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case createdAt
        case other(String)
    }
}

extension Square.SearchVendorsRequestSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

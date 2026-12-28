public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSort: Hashable, Sendable, JSON.Coded {
        public var field: Square.CustomerSort.Field?
        public var order: Square.CustomerSort.Order?

        public init(field: Square.CustomerSort.Field? = nil, order: Square.CustomerSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.CustomerSort.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CREATED_AT": .createdAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .createdAt: "CREATED_AT"
        case .other(let value): value
        }
    }
}

extension Square.CustomerSort.Order {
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

extension Square.CustomerSort {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case createdAt
        case other(String)
    }
}

extension Square.CustomerSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

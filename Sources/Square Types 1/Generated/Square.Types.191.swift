public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderSort: Hashable, Sendable, JSON.Coded {
        public var field: Square.TransferOrderSort.Field?
        public var order: Square.TransferOrderSort.Order?

        public init(field: Square.TransferOrderSort.Field? = nil, order: Square.TransferOrderSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.TransferOrderSort.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED_AT": .createdAt
            case "UPDATED_AT": .updatedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createdAt: "CREATED_AT"
        case .updatedAt: "UPDATED_AT"
        case .other(let value): value
        }
    }
}

extension Square.TransferOrderSort.Order {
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

extension Square.TransferOrderSort {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createdAt
        case updatedAt
        case other(String)
    }
}

extension Square.TransferOrderSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

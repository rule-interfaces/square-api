public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersSort: Hashable, Sendable, JSON.Coded {
        public var sortField: Square.SearchOrdersSort.SortField
        public var sortOrder: Square.SearchOrdersSort.SortOrder?

        public init(sortField: Square.SearchOrdersSort.SortField, sortOrder: Square.SearchOrdersSort.SortOrder? = nil) {
            self.sortField = sortField
            self.sortOrder = sortOrder
        }
    }
}

extension Square.SearchOrdersSort.SortField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED_AT": .createdAt
            case "UPDATED_AT": .updatedAt
            case "CLOSED_AT": .closedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createdAt: "CREATED_AT"
        case .updatedAt: "UPDATED_AT"
        case .closedAt: "CLOSED_AT"
        case .other(let value): value
        }
    }
}

extension Square.SearchOrdersSort.SortOrder {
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

extension Square.SearchOrdersSort {
    public enum SortField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createdAt
        case updatedAt
        case closedAt
        case other(String)
    }
}

extension Square.SearchOrdersSort {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

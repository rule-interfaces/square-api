public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchEventsSort: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var order: Square.SearchEventsSort.Order?

        public init(field: String? = nil, order: Square.SearchEventsSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.SearchEventsSort.Order {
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

extension Square.SearchEventsSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

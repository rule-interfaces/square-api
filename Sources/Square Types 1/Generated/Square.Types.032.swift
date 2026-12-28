public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRetrieveInventoryChangesSort: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var order: Square.BatchRetrieveInventoryChangesSort.Order?

        public init(field: String? = nil, order: Square.BatchRetrieveInventoryChangesSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.BatchRetrieveInventoryChangesSort.Order {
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

extension Square.BatchRetrieveInventoryChangesSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

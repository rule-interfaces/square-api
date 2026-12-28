public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalCheckoutQuerySort: Hashable, Sendable, JSON.Coded {
        public var sortOrder: Square.TerminalCheckoutQuerySort.SortOrder?

        public init(sortOrder: Square.TerminalCheckoutQuerySort.SortOrder? = nil) {
            self.sortOrder = sortOrder
        }
    }
}

extension Square.TerminalCheckoutQuerySort.SortOrder {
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

extension Square.TerminalCheckoutQuerySort {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

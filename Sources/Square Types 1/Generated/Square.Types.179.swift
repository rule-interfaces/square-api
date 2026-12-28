public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalActionQuerySort: Hashable, Sendable, JSON.Coded {
        public var sortOrder: Square.TerminalActionQuerySort.SortOrder?

        public init(sortOrder: Square.TerminalActionQuerySort.SortOrder? = nil) {
            self.sortOrder = sortOrder
        }
    }
}

extension Square.TerminalActionQuerySort.SortOrder {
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

extension Square.TerminalActionQuerySort {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

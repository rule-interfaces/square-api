public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersStateFilter: Hashable, Sendable, JSON.Coded {
        public var states: [Square.SearchOrdersStateFilter.States]

        public init(states: [Square.SearchOrdersStateFilter.States]) {
            self.states = states
        }
    }
}

extension Square.SearchOrdersStateFilter.States {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "DRAFT": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .draft: "DRAFT"
        case .other(let value): value
        }
    }
}

extension Square.SearchOrdersStateFilter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case completed
        case canceled
        case draft
        case other(String)
    }
}

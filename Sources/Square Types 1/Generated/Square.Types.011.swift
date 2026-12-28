public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeOptions: Hashable, Sendable, JSON.Coded {
        public var include: [Square.IncludeOptions.Include]?

        public init(include: [Square.IncludeOptions.Include]? = nil) {
            self.include = include
        }
    }
}

extension Square.IncludeOptions.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDE_NESTED_MODIFIERS": .includeNestedModifiers
            case "INCLUDE_ANCESTOR_MODIFIERS": .includeAncestorModifiers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .includeNestedModifiers: "INCLUDE_NESTED_MODIFIERS"
        case .includeAncestorModifiers: "INCLUDE_ANCESTOR_MODIFIERS"
        case .other(let value): value
        }
    }
}

extension Square.IncludeOptions {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case includeNestedModifiers
        case includeAncestorModifiers
        case other(String)
    }
}

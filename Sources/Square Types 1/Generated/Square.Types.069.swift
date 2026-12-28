public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVendorsRequestFilter: Hashable, Sendable, JSON.Coded {
        public var name: [String]?
        public var status: [Square.SearchVendorsRequestFilter.Status]?

        public init(name: [String]? = nil, status: [Square.SearchVendorsRequestFilter.Status]? = nil) {
            self.name = name
            self.status = status
        }
    }
}

extension Square.SearchVendorsRequestFilter.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Square.SearchVendorsRequestFilter {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

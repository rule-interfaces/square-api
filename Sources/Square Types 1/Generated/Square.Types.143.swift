public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShiftSort: Hashable, Sendable, JSON.Coded {
        public var field: Square.ScheduledShiftSort.Field?
        public var order: Square.ScheduledShiftSort.Order?

        public init(field: Square.ScheduledShiftSort.Field? = nil, order: Square.ScheduledShiftSort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Square.ScheduledShiftSort.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START_AT": .startAt
            case "END_AT": .endAt
            case "CREATED_AT": .createdAt
            case "UPDATED_AT": .updatedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startAt: "START_AT"
        case .endAt: "END_AT"
        case .createdAt: "CREATED_AT"
        case .updatedAt: "UPDATED_AT"
        case .other(let value): value
        }
    }
}

extension Square.ScheduledShiftSort.Order {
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

extension Square.ScheduledShiftSort {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startAt
        case endAt
        case createdAt
        case updatedAt
        case other(String)
    }
}

extension Square.ScheduledShiftSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShiftWorkday: Hashable, Sendable, JSON.Coded {
        public var dateRange: Square.DateRange?
        public var matchShiftsBy: Square.ShiftWorkday.MatchShiftsBy?
        public var defaultTimezone: String?

        public init(dateRange: Square.DateRange? = nil, matchShiftsBy: Square.ShiftWorkday.MatchShiftsBy? = nil, defaultTimezone: String? = nil) {
            self.dateRange = dateRange
            self.matchShiftsBy = matchShiftsBy
            self.defaultTimezone = defaultTimezone
        }
    }
}

extension Square.ShiftWorkday.MatchShiftsBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START_AT": .startAt
            case "END_AT": .endAt
            case "INTERSECTION": .intersection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startAt: "START_AT"
        case .endAt: "END_AT"
        case .intersection: "INTERSECTION"
        case .other(let value): value
        }
    }
}

extension Square.ShiftWorkday {
    public enum MatchShiftsBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startAt
        case endAt
        case intersection
        case other(String)
    }
}

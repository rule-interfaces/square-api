public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShiftWorkday: Hashable, Sendable, JSON.Coded {
        public var dateRange: Square.DateRange?
        public var matchScheduledShiftsBy: Square.ScheduledShiftWorkday.MatchScheduledShiftsBy?
        public var defaultTimezone: String?

        public init(dateRange: Square.DateRange? = nil, matchScheduledShiftsBy: Square.ScheduledShiftWorkday.MatchScheduledShiftsBy? = nil, defaultTimezone: String? = nil) {
            self.dateRange = dateRange
            self.matchScheduledShiftsBy = matchScheduledShiftsBy
            self.defaultTimezone = defaultTimezone
        }
    }
}

extension Square.ScheduledShiftWorkday.MatchScheduledShiftsBy {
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

extension Square.ScheduledShiftWorkday {
    public enum MatchScheduledShiftsBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startAt
        case endAt
        case intersection
        case other(String)
    }
}

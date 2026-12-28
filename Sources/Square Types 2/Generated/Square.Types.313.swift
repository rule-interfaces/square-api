public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimecardWorkday: Hashable, Sendable, JSON.Coded {
        public var dateRange: Square.DateRange?
        public var matchTimecardsBy: Square.TimecardWorkday.MatchTimecardsBy?
        public var defaultTimezone: String?

        public init(dateRange: Square.DateRange? = nil, matchTimecardsBy: Square.TimecardWorkday.MatchTimecardsBy? = nil, defaultTimezone: String? = nil) {
            self.dateRange = dateRange
            self.matchTimecardsBy = matchTimecardsBy
            self.defaultTimezone = defaultTimezone
        }
    }
}

extension Square.TimecardWorkday.MatchTimecardsBy {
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

extension Square.TimecardWorkday {
    public enum MatchTimecardsBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startAt
        case endAt
        case intersection
        case other(String)
    }
}

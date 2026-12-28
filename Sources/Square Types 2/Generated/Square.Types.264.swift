public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimecardFilter: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]?
        public var status: Square.TimecardFilter.Status?
        public var start: Square.TimeRange?
        public var end: Square.TimeRange?
        public var workday: Square.TimecardWorkday?
        public var teamMemberIds: [String]?

        public init(
            locationIds: [String]? = nil,
            status: Square.TimecardFilter.Status? = nil,
            start: Square.TimeRange? = nil,
            end: Square.TimeRange? = nil,
            workday: Square.TimecardWorkday? = nil,
            teamMemberIds: [String]? = nil
        ) {
            self.locationIds = locationIds
            self.status = status
            self.start = start
            self.end = end
            self.workday = workday
            self.teamMemberIds = teamMemberIds
        }
    }
}

extension Square.TimecardFilter.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Square.TimecardFilter {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}

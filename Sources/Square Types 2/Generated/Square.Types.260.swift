public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShiftFilter: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]?
        public var start: Square.TimeRange?
        public var end: Square.TimeRange?
        public var workday: Square.ScheduledShiftWorkday?
        public var teamMemberIds: [String]?
        public var assignmentStatus: Square.ScheduledShiftFilter.AssignmentStatus?
        public var scheduledShiftStatuses: [Square.ScheduledShiftFilter.ScheduledShiftStatuses]?

        public init(
            locationIds: [String]? = nil,
            start: Square.TimeRange? = nil,
            end: Square.TimeRange? = nil,
            workday: Square.ScheduledShiftWorkday? = nil,
            teamMemberIds: [String]? = nil,
            assignmentStatus: Square.ScheduledShiftFilter.AssignmentStatus? = nil,
            scheduledShiftStatuses: [Square.ScheduledShiftFilter.ScheduledShiftStatuses]? = nil
        ) {
            self.locationIds = locationIds
            self.start = start
            self.end = end
            self.workday = workday
            self.teamMemberIds = teamMemberIds
            self.assignmentStatus = assignmentStatus
            self.scheduledShiftStatuses = scheduledShiftStatuses
        }
    }
}

extension Square.ScheduledShiftFilter.AssignmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSIGNED": .assigned
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assigned: "ASSIGNED"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension Square.ScheduledShiftFilter.ScheduledShiftStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PUBLISHED": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .published: "PUBLISHED"
        case .other(let value): value
        }
    }
}

extension Square.ScheduledShiftFilter {
    public enum AssignmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assigned
        case unassigned
        case other(String)
    }
}

extension Square.ScheduledShiftFilter {
    public enum ScheduledShiftStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}

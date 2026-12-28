public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShiftQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.ScheduledShiftFilter?
        public var sort: Square.ScheduledShiftSort?

        public init(filter: Square.ScheduledShiftFilter? = nil, sort: Square.ScheduledShiftSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchScheduledShiftsResponse: Hashable, Sendable, JSON.Coded {
        public var scheduledShifts: [Square.ScheduledShift]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(scheduledShifts: [Square.ScheduledShift]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.scheduledShifts = scheduledShifts
            self.cursor = cursor
            self.errors = errors
        }
    }
}

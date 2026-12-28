public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTimecardResponse: Hashable, Sendable, JSON.Coded {
        public var timecard: Square.Timecard?
        public var errors: [Square.Error]?

        public init(timecard: Square.Timecard? = nil, errors: [Square.Error]? = nil) {
            self.timecard = timecard
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkweekConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var workweekConfigs: [Square.WorkweekConfig]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(workweekConfigs: [Square.WorkweekConfig]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.workweekConfigs = workweekConfigs
            self.cursor = cursor
            self.errors = errors
        }
    }
}

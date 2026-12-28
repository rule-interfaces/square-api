public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledShiftResponse: Hashable, Sendable, JSON.Coded {
        public var scheduledShift: Square.ScheduledShift?
        public var errors: [Square.Error]?

        public init(scheduledShift: Square.ScheduledShift? = nil, errors: [Square.Error]? = nil) {
            self.scheduledShift = scheduledShift
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishScheduledShiftResponse: Hashable, Sendable, JSON.Coded {
        public var scheduledShift: Square.ScheduledShift?
        public var errors: [Square.Error]?

        public init(scheduledShift: Square.ScheduledShift? = nil, errors: [Square.Error]? = nil) {
            self.scheduledShift = scheduledShift
            self.errors = errors
        }
    }
}

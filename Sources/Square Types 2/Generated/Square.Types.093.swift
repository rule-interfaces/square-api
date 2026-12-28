public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTimecardResponse: Hashable, Sendable, JSON.Coded {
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
    public struct RetrieveTimecardResponse: Hashable, Sendable, JSON.Coded {
        public var timecard: Square.Timecard?
        public var errors: [Square.Error]?

        public init(timecard: Square.Timecard? = nil, errors: [Square.Error]? = nil) {
            self.timecard = timecard
            self.errors = errors
        }
    }
}

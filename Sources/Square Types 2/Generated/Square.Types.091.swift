public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTimecardsResponse: Hashable, Sendable, JSON.Coded {
        public var timecards: [Square.Timecard]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(timecards: [Square.Timecard]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.timecards = timecards
            self.cursor = cursor
            self.errors = errors
        }
    }
}

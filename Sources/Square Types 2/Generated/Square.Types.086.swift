public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShiftQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.ShiftFilter?
        public var sort: Square.ShiftSort?

        public init(filter: Square.ShiftFilter? = nil, sort: Square.ShiftSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchShiftsResponse: Hashable, Sendable, JSON.Coded {
        public var shifts: [Square.Shift]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(shifts: [Square.Shift]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.shifts = shifts
            self.cursor = cursor
            self.errors = errors
        }
    }
}

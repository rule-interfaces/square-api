public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShiftResponse: Hashable, Sendable, JSON.Coded {
        public var shift: Square.Shift?
        public var errors: [Square.Error]?

        public init(shift: Square.Shift? = nil, errors: [Square.Error]? = nil) {
            self.shift = shift
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShiftResponse: Hashable, Sendable, JSON.Coded {
        public var shift: Square.Shift?
        public var errors: [Square.Error]?

        public init(shift: Square.Shift? = nil, errors: [Square.Error]? = nil) {
            self.shift = shift
            self.errors = errors
        }
    }
}

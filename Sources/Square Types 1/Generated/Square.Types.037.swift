public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBreakTypeResponse: Hashable, Sendable, JSON.Coded {
        public var breakType: Square.BreakType?
        public var errors: [Square.Error]?

        public init(breakType: Square.BreakType? = nil, errors: [Square.Error]? = nil) {
            self.breakType = breakType
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBreakTypeResponse: Hashable, Sendable, JSON.Coded {
        public var breakType: Square.BreakType?
        public var errors: [Square.Error]?

        public init(breakType: Square.BreakType? = nil, errors: [Square.Error]? = nil) {
            self.breakType = breakType
            self.errors = errors
        }
    }
}

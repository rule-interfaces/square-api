public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTerminalCheckoutsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var checkouts: [Square.TerminalCheckout]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, checkouts: [Square.TerminalCheckout]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.checkouts = checkouts
            self.cursor = cursor
        }
    }
}

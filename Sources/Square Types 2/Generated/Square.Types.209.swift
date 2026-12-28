public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTerminalRefundsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var refunds: [Square.TerminalRefund]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, refunds: [Square.TerminalRefund]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.refunds = refunds
            self.cursor = cursor
        }
    }
}

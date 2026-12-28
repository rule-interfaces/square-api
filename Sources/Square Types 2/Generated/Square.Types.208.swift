public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalRefundQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.TerminalRefundQueryFilter?
        public var sort: Square.TerminalRefundQuerySort?

        public init(filter: Square.TerminalRefundQueryFilter? = nil, sort: Square.TerminalRefundQuerySort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

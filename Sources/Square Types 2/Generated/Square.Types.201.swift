public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalCheckoutQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.TerminalCheckoutQueryFilter?
        public var sort: Square.TerminalCheckoutQuerySort?

        public init(filter: Square.TerminalCheckoutQueryFilter? = nil, sort: Square.TerminalCheckoutQuerySort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

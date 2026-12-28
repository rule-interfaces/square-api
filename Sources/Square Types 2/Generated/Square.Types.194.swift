public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalActionQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.TerminalActionQueryFilter?
        public var sort: Square.TerminalActionQuerySort?

        public init(filter: Square.TerminalActionQueryFilter? = nil, sort: Square.TerminalActionQuerySort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

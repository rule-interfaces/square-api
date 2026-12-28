public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.SearchOrdersFilter?
        public var sort: Square.SearchOrdersSort?

        public init(filter: Square.SearchOrdersFilter? = nil, sort: Square.SearchOrdersSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

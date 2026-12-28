public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerCustomAttributeFilters: Hashable, Sendable, JSON.Coded {
        public var filters: [Square.CustomerCustomAttributeFilter]?

        public init(filters: [Square.CustomerCustomAttributeFilter]? = nil) {
            self.filters = filters
        }
    }
}

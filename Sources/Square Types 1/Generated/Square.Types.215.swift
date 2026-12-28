public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerTextFilter: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        public var fuzzy: String?

        public init(exact: String? = nil, fuzzy: String? = nil) {
            self.exact = exact
            self.fuzzy = fuzzy
        }
    }
}

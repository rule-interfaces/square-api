public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogObjectCategory: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var ordinal: Int64?

        public init(id: String? = nil, ordinal: Int64? = nil) {
            self.id = id
            self.ordinal = ordinal
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryText: Hashable, Sendable, JSON.Coded {
        public var keywords: [String]

        public init(keywords: [String]) {
            self.keywords = keywords
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryItemsForTax: Hashable, Sendable, JSON.Coded {
        public var taxIds: [String]

        public init(taxIds: [String]) {
            self.taxIds = taxIds
        }
    }
}

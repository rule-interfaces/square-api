public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryItemVariationsForItemOptionValues: Hashable, Sendable, JSON.Coded {
        public var itemOptionValueIds: [String]?

        public init(itemOptionValueIds: [String]? = nil) {
            self.itemOptionValueIds = itemOptionValueIds
        }
    }
}

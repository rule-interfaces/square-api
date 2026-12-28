public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemOptionValueForItemVariation: Hashable, Sendable, JSON.Coded {
        public var itemOptionId: String?
        public var itemOptionValueId: String?

        public init(itemOptionId: String? = nil, itemOptionValueId: String? = nil) {
            self.itemOptionId = itemOptionId
            self.itemOptionValueId = itemOptionValueId
        }
    }
}

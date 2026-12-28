public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemOptionForItem: Hashable, Sendable, JSON.Coded {
        public var itemOptionId: String?

        public init(itemOptionId: String? = nil) {
            self.itemOptionId = itemOptionId
        }
    }
}

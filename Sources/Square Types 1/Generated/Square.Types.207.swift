public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogStockConversion: Hashable, Sendable, JSON.Coded {
        public var stockableItemVariationId: String
        public var stockableQuantity: String
        public var nonstockableQuantity: String

        public init(stockableItemVariationId: String, stockableQuantity: String, nonstockableQuantity: String) {
            self.stockableItemVariationId = stockableItemVariationId
            self.stockableQuantity = stockableQuantity
            self.nonstockableQuantity = nonstockableQuantity
        }
    }
}

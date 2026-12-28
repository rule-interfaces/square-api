public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQuery: Hashable, Sendable, JSON.Coded {
        public var sortedAttributeQuery: Square.CatalogQuerySortedAttribute?
        public var exactQuery: Square.CatalogQueryExact?
        public var setQuery: Square.CatalogQuerySet?
        public var prefixQuery: Square.CatalogQueryPrefix?
        public var rangeQuery: Square.CatalogQueryRange?
        public var textQuery: Square.CatalogQueryText?
        public var itemsForTaxQuery: Square.CatalogQueryItemsForTax?
        public var itemsForModifierListQuery: Square.CatalogQueryItemsForModifierList?
        public var itemsForItemOptionsQuery: Square.CatalogQueryItemsForItemOptions?
        public var itemVariationsForItemOptionValuesQuery: Square.CatalogQueryItemVariationsForItemOptionValues?
        public var modifiersForChildListQuery: Square.CatalogQueryModifiersForChildList?

        public init(
            sortedAttributeQuery: Square.CatalogQuerySortedAttribute? = nil,
            exactQuery: Square.CatalogQueryExact? = nil,
            setQuery: Square.CatalogQuerySet? = nil,
            prefixQuery: Square.CatalogQueryPrefix? = nil,
            rangeQuery: Square.CatalogQueryRange? = nil,
            textQuery: Square.CatalogQueryText? = nil,
            itemsForTaxQuery: Square.CatalogQueryItemsForTax? = nil,
            itemsForModifierListQuery: Square.CatalogQueryItemsForModifierList? = nil,
            itemsForItemOptionsQuery: Square.CatalogQueryItemsForItemOptions? = nil,
            itemVariationsForItemOptionValuesQuery: Square.CatalogQueryItemVariationsForItemOptionValues? = nil,
            modifiersForChildListQuery: Square.CatalogQueryModifiersForChildList? = nil
        ) {
            self.sortedAttributeQuery = sortedAttributeQuery
            self.exactQuery = exactQuery
            self.setQuery = setQuery
            self.prefixQuery = prefixQuery
            self.rangeQuery = rangeQuery
            self.textQuery = textQuery
            self.itemsForTaxQuery = itemsForTaxQuery
            self.itemsForModifierListQuery = itemsForModifierListQuery
            self.itemsForItemOptionsQuery = itemsForItemOptionsQuery
            self.itemVariationsForItemOptionValuesQuery = itemVariationsForItemOptionValuesQuery
            self.modifiersForChildListQuery = modifiersForChildListQuery
        }
    }
}

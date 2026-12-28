public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeDefinitionSelectionConfig: Hashable, Sendable, JSON.Coded {
        public var maxAllowedSelections: Int64?
        public var allowedSelections: [Square.CatalogCustomAttributeDefinitionSelectionConfigCustomAttributeSelection]?

        public init(maxAllowedSelections: Int64? = nil, allowedSelections: [Square.CatalogCustomAttributeDefinitionSelectionConfigCustomAttributeSelection]? = nil) {
            self.maxAllowedSelections = maxAllowedSelections
            self.allowedSelections = allowedSelections
        }
    }
}

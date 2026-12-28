public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCatalogItemsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var items: [Square.CatalogObject]?
        public var cursor: String?
        public var matchedVariationIds: [String]?
        public var includedResources: Square.IncludedResources?

        public init(
            errors: [Square.Error]? = nil,
            items: [Square.CatalogObject]? = nil,
            cursor: String? = nil,
            matchedVariationIds: [String]? = nil,
            includedResources: Square.IncludedResources? = nil
        ) {
            self.errors = errors
            self.items = items
            self.cursor = cursor
            self.matchedVariationIds = matchedVariationIds
            self.includedResources = includedResources
        }
    }
}

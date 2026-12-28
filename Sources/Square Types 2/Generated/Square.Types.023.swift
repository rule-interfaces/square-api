public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRetrieveCatalogObjectsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var objects: [Square.CatalogObject]?
        public var relatedObjects: [Square.CatalogObject]?
        public var includedResources: Square.IncludedResources?

        public init(errors: [Square.Error]? = nil, objects: [Square.CatalogObject]? = nil, relatedObjects: [Square.CatalogObject]? = nil, includedResources: Square.IncludedResources? = nil) {
            self.errors = errors
            self.objects = objects
            self.relatedObjects = relatedObjects
            self.includedResources = includedResources
        }
    }
}

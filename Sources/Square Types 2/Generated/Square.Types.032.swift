public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCatalogObjectsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var cursor: String?
        public var objects: [Square.CatalogObject]?
        public var relatedObjects: [Square.CatalogObject]?
        public var latestTime: String?
        public var includedResources: Square.IncludedResources?

        public init(
            errors: [Square.Error]? = nil,
            cursor: String? = nil,
            objects: [Square.CatalogObject]? = nil,
            relatedObjects: [Square.CatalogObject]? = nil,
            latestTime: String? = nil,
            includedResources: Square.IncludedResources? = nil
        ) {
            self.errors = errors
            self.cursor = cursor
            self.objects = objects
            self.relatedObjects = relatedObjects
            self.latestTime = latestTime
            self.includedResources = includedResources
        }
    }
}

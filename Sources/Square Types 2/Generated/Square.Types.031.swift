public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCatalogObjectResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var object: Square.Indirect<Square.CatalogObject>?
        public var relatedObjects: [Square.CatalogObject]?

        public init(errors: [Square.Error]? = nil, object: Square.Indirect<Square.CatalogObject>? = nil, relatedObjects: [Square.CatalogObject]? = nil) {
            self.errors = errors
            self.object = object
            self.relatedObjects = relatedObjects
        }
    }
}

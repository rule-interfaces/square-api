public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertCatalogObjectResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var catalogObject: Square.Indirect<Square.CatalogObject>?
        public var idMappings: [Square.CatalogIdMapping]?

        public init(errors: [Square.Error]? = nil, catalogObject: Square.Indirect<Square.CatalogObject>? = nil, idMappings: [Square.CatalogIdMapping]? = nil) {
            self.errors = errors
            self.catalogObject = catalogObject
            self.idMappings = idMappings
        }
    }
}

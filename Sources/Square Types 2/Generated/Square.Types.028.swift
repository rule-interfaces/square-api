public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCatalogResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var cursor: String?
        public var objects: [Square.CatalogObject]?

        public init(errors: [Square.Error]? = nil, cursor: String? = nil, objects: [Square.CatalogObject]? = nil) {
            self.errors = errors
            self.cursor = cursor
            self.objects = objects
        }
    }
}

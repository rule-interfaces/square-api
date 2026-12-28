public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCatalogImageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var image: Square.Indirect<Square.CatalogObject>?

        public init(errors: [Square.Error]? = nil, image: Square.Indirect<Square.CatalogObject>? = nil) {
            self.errors = errors
            self.image = image
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCatalogImageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var image: Square.Indirect<Square.CatalogObject>?

        public init(errors: [Square.Error]? = nil, image: Square.Indirect<Square.CatalogObject>? = nil) {
            self.errors = errors
            self.image = image
        }
    }
}

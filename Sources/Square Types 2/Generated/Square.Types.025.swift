public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCatalogImageRequest: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var image: Square.Indirect<Square.CatalogObject>
        public var objectId: String?
        public var isPrimary: Bool?

        public init(idempotencyKey: String, image: Square.Indirect<Square.CatalogObject>, objectId: String? = nil, isPrimary: Bool? = nil) {
            self.idempotencyKey = idempotencyKey
            self.image = image
            self.objectId = objectId
            self.isPrimary = isPrimary
        }
    }
}

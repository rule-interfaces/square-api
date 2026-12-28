public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogIdMapping: Hashable, Sendable, JSON.Coded {
        public var clientObjectId: String?
        public var objectId: String?

        public init(clientObjectId: String? = nil, objectId: String? = nil) {
            self.clientObjectId = clientObjectId
            self.objectId = objectId
        }
    }
}

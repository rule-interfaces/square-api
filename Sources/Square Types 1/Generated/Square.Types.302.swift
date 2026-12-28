public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogObjectReference: Hashable, Sendable, JSON.Coded {
        public var objectId: String?
        public var catalogVersion: Int64?

        public init(objectId: String? = nil, catalogVersion: Int64? = nil) {
            self.objectId = objectId
            self.catalogVersion = catalogVersion
        }
    }
}

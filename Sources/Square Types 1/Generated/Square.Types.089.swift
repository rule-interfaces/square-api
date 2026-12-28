public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogV1Id: Hashable, Sendable, JSON.Coded {
        public var catalogV1Id: String?
        public var locationId: String?

        public init(catalogV1Id: String? = nil, locationId: String? = nil) {
            self.catalogV1Id = catalogV1Id
            self.locationId = locationId
        }
    }
}

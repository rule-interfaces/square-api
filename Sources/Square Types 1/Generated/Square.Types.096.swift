public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogImage: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var url: String?
        public var caption: String?
        public var photoStudioOrderId: String?

        public init(name: String? = nil, url: String? = nil, caption: String? = nil, photoStudioOrderId: String? = nil) {
            self.name = name
            self.url = url
            self.caption = caption
            self.photoStudioOrderId = photoStudioOrderId
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryPrefix: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var attributePrefix: String

        public init(attributeName: String, attributePrefix: String) {
            self.attributeName = attributeName
            self.attributePrefix = attributePrefix
        }
    }
}

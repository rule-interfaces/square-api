public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryExact: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var attributeValue: String

        public init(attributeName: String, attributeValue: String) {
            self.attributeName = attributeName
            self.attributeValue = attributeValue
        }
    }
}

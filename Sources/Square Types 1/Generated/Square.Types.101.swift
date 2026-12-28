public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQuerySet: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var attributeValues: [String]

        public init(attributeName: String, attributeValues: [String]) {
            self.attributeName = attributeName
            self.attributeValues = attributeValues
        }
    }
}

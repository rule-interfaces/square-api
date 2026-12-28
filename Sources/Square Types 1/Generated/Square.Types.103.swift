public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryRange: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var attributeMinValue: Int64?
        public var attributeMaxValue: Int64?

        public init(attributeName: String, attributeMinValue: Int64? = nil, attributeMaxValue: Int64? = nil) {
            self.attributeName = attributeName
            self.attributeMinValue = attributeMinValue
            self.attributeMaxValue = attributeMaxValue
        }
    }
}

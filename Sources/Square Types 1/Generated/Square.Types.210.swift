public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeDefinitionNumberConfig: Hashable, Sendable, JSON.Coded {
        public var precision: Int64?

        public init(precision: Int64? = nil) {
            self.precision = precision
        }
    }
}

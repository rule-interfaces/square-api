public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeDefinitionStringConfig: Hashable, Sendable, JSON.Coded {
        public var enforceUniqueness: Bool?

        public init(enforceUniqueness: Bool? = nil) {
            self.enforceUniqueness = enforceUniqueness
        }
    }
}

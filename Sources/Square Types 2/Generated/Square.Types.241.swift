public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedResources: Hashable, Sendable, JSON.Coded {
        public var nestedModifiers: [Square.CatalogObject]?
        public var ancestorModifiers: [Square.CatalogObject]?

        public init(nestedModifiers: [Square.CatalogObject]? = nil, ancestorModifiers: [Square.CatalogObject]? = nil) {
            self.nestedModifiers = nestedModifiers
            self.ancestorModifiers = ancestorModifiers
        }
    }
}

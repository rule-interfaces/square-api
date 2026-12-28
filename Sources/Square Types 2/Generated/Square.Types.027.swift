public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogInfoResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var limits: Square.CatalogInfoResponseLimits?
        public var standardUnitDescriptionGroup: Square.StandardUnitDescriptionGroup?

        public init(errors: [Square.Error]? = nil, limits: Square.CatalogInfoResponseLimits? = nil, standardUnitDescriptionGroup: Square.StandardUnitDescriptionGroup? = nil) {
            self.errors = errors
            self.limits = limits
            self.standardUnitDescriptionGroup = standardUnitDescriptionGroup
        }
    }
}

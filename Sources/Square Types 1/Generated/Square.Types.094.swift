public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogProductSet: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var productIdsAny: [String]?
        public var productIdsAll: [String]?
        public var quantityExact: Int64?
        public var quantityMin: Int64?
        public var quantityMax: Int64?
        public var allProducts: Bool?

        public init(
            name: String? = nil,
            productIdsAny: [String]? = nil,
            productIdsAll: [String]? = nil,
            quantityExact: Int64? = nil,
            quantityMin: Int64? = nil,
            quantityMax: Int64? = nil,
            allProducts: Bool? = nil
        ) {
            self.name = name
            self.productIdsAny = productIdsAny
            self.productIdsAll = productIdsAll
            self.quantityExact = quantityExact
            self.quantityMin = quantityMin
            self.quantityMax = quantityMax
            self.allProducts = allProducts
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemVariationVendorInformation: Hashable, Sendable, JSON.Coded {
        public var vendorId: String?
        public var vendorCode: String?
        public var unitCostMoney: Square.Money?

        public init(vendorId: String? = nil, vendorCode: String? = nil, unitCostMoney: Square.Money? = nil) {
            self.vendorId = vendorId
            self.vendorCode = vendorCode
            self.unitCostMoney = unitCostMoney
        }
    }
}

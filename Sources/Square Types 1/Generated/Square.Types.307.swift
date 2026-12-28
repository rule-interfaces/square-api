public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPricingBlocklistsBlockedTax: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var taxUid: String?
        public var taxCatalogObjectId: String?

        public init(uid: String? = nil, taxUid: String? = nil, taxCatalogObjectId: String? = nil) {
            self.uid = uid
            self.taxUid = taxUid
            self.taxCatalogObjectId = taxCatalogObjectId
        }
    }
}

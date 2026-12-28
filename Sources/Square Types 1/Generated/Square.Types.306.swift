public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPricingBlocklistsBlockedDiscount: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var discountUid: String?
        public var discountCatalogObjectId: String?

        public init(uid: String? = nil, discountUid: String? = nil, discountCatalogObjectId: String? = nil) {
            self.uid = uid
            self.discountUid = discountUid
            self.discountCatalogObjectId = discountCatalogObjectId
        }
    }
}

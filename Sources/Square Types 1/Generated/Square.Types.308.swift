public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPricingBlocklistsBlockedServiceCharge: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var serviceChargeUid: String?
        public var serviceChargeCatalogObjectId: String?

        public init(uid: String? = nil, serviceChargeUid: String? = nil, serviceChargeCatalogObjectId: String? = nil) {
            self.uid = uid
            self.serviceChargeUid = serviceChargeUid
            self.serviceChargeCatalogObjectId = serviceChargeCatalogObjectId
        }
    }
}

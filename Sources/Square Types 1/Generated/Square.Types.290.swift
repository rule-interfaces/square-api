public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderLine: Hashable, Sendable, JSON.Coded {
        public var itemVariationId: String
        public var quantityOrdered: String
        public var uid: String?
        public var quantityPending: String?
        public var quantityReceived: String?
        public var quantityDamaged: String?
        public var quantityCanceled: String?

        public init(
            itemVariationId: String,
            quantityOrdered: String,
            uid: String? = nil,
            quantityPending: String? = nil,
            quantityReceived: String? = nil,
            quantityDamaged: String? = nil,
            quantityCanceled: String? = nil
        ) {
            self.itemVariationId = itemVariationId
            self.quantityOrdered = quantityOrdered
            self.uid = uid
            self.quantityPending = quantityPending
            self.quantityReceived = quantityReceived
            self.quantityDamaged = quantityDamaged
            self.quantityCanceled = quantityCanceled
        }
    }
}

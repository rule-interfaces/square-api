public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderGoodsReceiptLineItem: Hashable, Sendable, JSON.Coded {
        public var transferOrderLineUid: String
        public var quantityReceived: String?
        public var quantityDamaged: String?
        public var quantityCanceled: String?

        public init(transferOrderLineUid: String, quantityReceived: String? = nil, quantityDamaged: String? = nil, quantityCanceled: String? = nil) {
            self.transferOrderLineUid = transferOrderLineUid
            self.quantityReceived = quantityReceived
            self.quantityDamaged = quantityDamaged
            self.quantityCanceled = quantityCanceled
        }
    }
}

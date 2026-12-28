public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTransferOrderLineData: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var itemVariationId: String?
        public var quantityOrdered: String?
        public var remove: Bool?

        public init(uid: String? = nil, itemVariationId: String? = nil, quantityOrdered: String? = nil, remove: Bool? = nil) {
            self.uid = uid
            self.itemVariationId = itemVariationId
            self.quantityOrdered = quantityOrdered
            self.remove = remove
        }
    }
}

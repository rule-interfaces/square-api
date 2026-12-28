public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTransferOrderLineData: Hashable, Sendable, JSON.Coded {
        public var itemVariationId: String
        public var quantityOrdered: String

        public init(itemVariationId: String, quantityOrdered: String) {
            self.itemVariationId = itemVariationId
            self.quantityOrdered = quantityOrdered
        }
    }
}

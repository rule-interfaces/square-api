public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInventoryAdjustmentReasonResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var adjustmentReason: Square.InventoryAdjustmentReason?

        public init(errors: [Square.Error]? = nil, adjustmentReason: Square.InventoryAdjustmentReason? = nil) {
            self.errors = errors
            self.adjustmentReason = adjustmentReason
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteInventoryAdjustmentReasonResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var adjustmentReason: Square.InventoryAdjustmentReason?

        public init(errors: [Square.Error]? = nil, adjustmentReason: Square.InventoryAdjustmentReason? = nil) {
            self.errors = errors
            self.adjustmentReason = adjustmentReason
        }
    }
}

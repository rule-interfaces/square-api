public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveInventoryAdjustmentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var adjustment: Square.InventoryAdjustment?

        public init(errors: [Square.Error]? = nil, adjustment: Square.InventoryAdjustment? = nil) {
            self.errors = errors
            self.adjustment = adjustment
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateInventoryAdjustmentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var adjustment: Square.InventoryAdjustment?

        public init(errors: [Square.Error]? = nil, adjustment: Square.InventoryAdjustment? = nil) {
            self.errors = errors
            self.adjustment = adjustment
        }
    }
}

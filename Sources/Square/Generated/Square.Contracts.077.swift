import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.AdjustmentReasons {
    public struct Create: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public var create: Square.Path.Inventory.AdjustmentReasons.Create { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons.Create {
    public func callAsFunction(idempotencyKey: String, adjustmentReason: Square.InventoryAdjustmentReason) async throws(Square.Failure) -> Square.CreateInventoryAdjustmentReasonResponse {
        try await self.contract.inventory.adjustmentReasons.create(
            SquareContracts2.Inventory.AdjustmentReasons.Create.RequestValues.CallAsFunction(idempotencyKey: idempotencyKey, adjustmentReason: adjustmentReason)
        )
    }
}

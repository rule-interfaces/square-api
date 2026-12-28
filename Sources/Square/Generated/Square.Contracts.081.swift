import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.AdjustmentReasons {
    public struct Update: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public var update: Square.Path.Inventory.AdjustmentReasons.Update { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons.Update {
    public func callAsFunction(
        reasonId: Square.InventoryAdjustmentReasonId,
        adjustmentReason: Square.InventoryAdjustmentReason
    ) async throws(Square.Failure) -> Square.UpdateInventoryAdjustmentReasonResponse {
        try await self.contract.inventory.adjustmentReasons.update(
            SquareContracts2.Inventory.AdjustmentReasons.Update.RequestValues.CallAsFunction(reasonId: reasonId, adjustmentReason: adjustmentReason)
        )
    }
}

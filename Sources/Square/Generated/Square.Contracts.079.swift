import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.AdjustmentReasons {
    public struct Restore: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public var restore: Square.Path.Inventory.AdjustmentReasons.Restore { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons.Restore {
    public func callAsFunction(reasonId: Square.InventoryAdjustmentReasonId) async throws(Square.Failure) -> Square.RestoreInventoryAdjustmentReasonResponse {
        try await self.contract.inventory.adjustmentReasons.restore(SquareContracts2.Inventory.AdjustmentReasons.Restore.RequestValues.CallAsFunction(reasonId: reasonId))
    }
}

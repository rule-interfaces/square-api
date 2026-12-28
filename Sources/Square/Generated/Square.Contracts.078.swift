import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.AdjustmentReasons {
    public struct Delete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public var delete: Square.Path.Inventory.AdjustmentReasons.Delete { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons.Delete {
    public func callAsFunction(reasonId: Square.InventoryAdjustmentReasonId) async throws(Square.Failure) -> Square.DeleteInventoryAdjustmentReasonResponse {
        try await self.contract.inventory.adjustmentReasons.delete(SquareContracts2.Inventory.AdjustmentReasons.Delete.RequestValues.CallAsFunction(reasonId: reasonId))
    }
}

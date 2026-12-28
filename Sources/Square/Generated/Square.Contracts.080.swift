import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.AdjustmentReasons {
    public struct Retrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public var retrieve: Square.Path.Inventory.AdjustmentReasons.Retrieve { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons.Retrieve {
    public func callAsFunction(reasonId: Square.InventoryAdjustmentReasonId) async throws(Square.Failure) -> Square.RetrieveInventoryAdjustmentReasonResponse {
        try await self.contract.inventory.adjustmentReasons.retrieve(SquareContracts2.Inventory.AdjustmentReasons.Retrieve.RequestValues.CallAsFunction(reasonId: reasonId))
    }
}

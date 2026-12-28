import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.Adjustments {
    public struct Update: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.Adjustments {
    public var update: Square.Path.Inventory.Adjustments.Update { .init(contract: contract) }
}

extension Square.Path.Inventory.Adjustments.Update {
    public func callAsFunction(idempotencyKey: String, adjustment: Square.InventoryAdjustment) async throws(Square.Failure) -> Square.UpdateInventoryAdjustmentResponse {
        try await self.contract.inventory.adjustments.update(SquareContracts2.Inventory.Adjustments.Update.RequestValues.CallAsFunction(idempotencyKey: idempotencyKey, adjustment: adjustment))
    }
}

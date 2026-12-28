import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory.Adjustments {
    public struct Item: Sendable {
        package let contract: SquareContracts.API
        package let adjustmentId: String
    }
}

extension Square.Path.Inventory.Adjustments {
    public func callAsFunction(_ adjustmentId: String) -> Square.Path.Inventory.Adjustments.Item { .init(contract: contract, adjustmentId: adjustmentId) }
}

extension Square.Path.Inventory.Adjustments.Item {
    public func get() async throws(Square.Failure) -> Square.RetrieveInventoryAdjustmentResponse { try await self.contract.inventory.adjustments.get(adjustmentId: self.adjustmentId) }
}

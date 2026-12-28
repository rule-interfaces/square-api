import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory.Adjustment {
    public struct Item: Sendable {
        package let contract: SquareContracts.API
        package let adjustmentId: String
    }
}

extension Square.Path.Inventory.Adjustment {
    public func callAsFunction(_ adjustmentId: String) -> Square.Path.Inventory.Adjustment.Item { .init(contract: contract, adjustmentId: adjustmentId) }
}

extension Square.Path.Inventory.Adjustment.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.RetrieveInventoryAdjustmentResponse { try await self.contract.inventory.adjustment.get(adjustmentId: self.adjustmentId) }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory {
    public struct BatchChange: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var batchChange: Square.Path.Inventory.BatchChange { .init(contract: contract) }
}

extension Square.Path.Inventory.BatchChange {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(idempotencyKey: String, changes: [Square.InventoryChange]? = nil, ignoreUnchangedCounts: Bool? = nil) async throws(Square.Failure) -> Square.BatchChangeInventoryResponse {
        try await self.contract.inventory.batchChange.create(
            SquareContracts2.Inventory.BatchChange.Request.Create(idempotencyKey: idempotencyKey, changes: changes, ignoreUnchangedCounts: ignoreUnchangedCounts)
        )
    }
}

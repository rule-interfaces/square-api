import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory.Changes {
    public struct BatchCreate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.Changes {
    public var batchCreate: Square.Path.Inventory.Changes.BatchCreate { .init(contract: contract) }
}

extension Square.Path.Inventory.Changes.BatchCreate {
    public func create(idempotencyKey: String, changes: [Square.InventoryChange]? = nil, ignoreUnchangedCounts: Bool? = nil) async throws(Square.Failure) -> Square.BatchChangeInventoryResponse {
        try await self.contract.inventory.changes.batchCreate.create(
            SquareContracts2.Inventory.Changes.BatchCreate.Request.Create(idempotencyKey: idempotencyKey, changes: changes, ignoreUnchangedCounts: ignoreUnchangedCounts)
        )
    }
}

public import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory.Changes {
    public struct BatchRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.Changes {
    public var batchRetrieve: Square.Path.Inventory.Changes.BatchRetrieve { .init(contract: contract) }
}

extension Square.Path.Inventory.Changes.BatchRetrieve {
    public func create(
        catalogObjectIds: [String]? = nil,
        locationIds: [String]? = nil,
        types: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.Types]? = nil,
        states: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.States]? = nil,
        updatedAfter: String? = nil,
        updatedBefore: String? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        sort: Square.BatchRetrieveInventoryChangesSort? = nil,
        reasonIds: [Square.InventoryAdjustmentReasonId]? = nil
    ) async throws(Square.Failure) -> Square.BatchRetrieveInventoryChangesResponse {
        try await self.contract.inventory.changes.batchRetrieve.create(
            SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create(
                catalogObjectIds: catalogObjectIds,
                locationIds: locationIds,
                types: types,
                states: states,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                cursor: cursor,
                limit: limit,
                sort: sort,
                reasonIds: reasonIds
            )
        )
    }
}

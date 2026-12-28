public import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Inventory {
    public struct BatchRetrieveChanges: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var batchRetrieveChanges: Square.Path.Inventory.BatchRetrieveChanges { .init(contract: contract) }
}

extension Square.Path.Inventory.BatchRetrieveChanges {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        catalogObjectIds: [String]? = nil,
        locationIds: [String]? = nil,
        types: [SquareContracts2.Inventory.BatchRetrieveChanges.Request.Create.Types]? = nil,
        states: [SquareContracts2.Inventory.BatchRetrieveChanges.Request.Create.States]? = nil,
        updatedAfter: String? = nil,
        updatedBefore: String? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        sort: Square.BatchRetrieveInventoryChangesSort? = nil,
        reasonIds: [Square.InventoryAdjustmentReasonId]? = nil
    ) async throws(Square.Failure) -> Square.BatchRetrieveInventoryChangesResponse {
        try await self.contract.inventory.batchRetrieveChanges.create(
            SquareContracts2.Inventory.BatchRetrieveChanges.Request.Create(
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

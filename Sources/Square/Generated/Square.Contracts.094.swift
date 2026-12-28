public import Square_Contracts_2
public import Square_Types
public import Square_Types_1

extension Square.Path.Inventory.Counts {
    public struct BatchRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory.Counts {
    public var batchRetrieve: Square.Path.Inventory.Counts.BatchRetrieve { .init(contract: contract) }
}

extension Square.Path.Inventory.Counts.BatchRetrieve {
    public func create(
        catalogObjectIds: [String]? = nil,
        locationIds: [String]? = nil,
        updatedAfter: String? = nil,
        cursor: String? = nil,
        states: [SquareContracts2.Inventory.Counts.BatchRetrieve.Request.Create.States]? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.BatchRetrieveInventoryCountsResponse {
        try await self.contract.inventory.counts.batchRetrieve.create(
            SquareContracts2.Inventory.Counts.BatchRetrieve.Request.Create(
                catalogObjectIds: catalogObjectIds,
                locationIds: locationIds,
                updatedAfter: updatedAfter,
                cursor: cursor,
                states: states,
                limit: limit
            )
        )
    }
}

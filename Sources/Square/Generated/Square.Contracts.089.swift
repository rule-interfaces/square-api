public import Square_Contracts_2
public import Square_Types
public import Square_Types_1

extension Square.Path.Inventory {
    public struct BatchRetrieveCounts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var batchRetrieveCounts: Square.Path.Inventory.BatchRetrieveCounts { .init(contract: contract) }
}

extension Square.Path.Inventory.BatchRetrieveCounts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        catalogObjectIds: [String]? = nil,
        locationIds: [String]? = nil,
        updatedAfter: String? = nil,
        cursor: String? = nil,
        states: [SquareContracts2.Inventory.BatchRetrieveCounts.Request.Create.States]? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.BatchRetrieveInventoryCountsResponse {
        try await self.contract.inventory.batchRetrieveCounts.create(
            SquareContracts2.Inventory.BatchRetrieveCounts.Request.Create(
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

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.CatalogObject {
    public struct Changes: Sendable {
        package let contract: SquareContracts.API
        package let catalogObjectId: String
    }
}

extension Square.Path.CatalogObject {
    public var changes: Square.Path.CatalogObject.Changes { .init(contract: contract, catalogObjectId: catalogObjectId) }
}

extension Square.Path.CatalogObject.Changes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(locationIds: String? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.RetrieveInventoryChangesResponse {
        try await self.contract.inventory.changes.get(catalogObjectId: self.catalogObjectId, SquareContracts2.Inventory.Changes.Request.GetQuery(locationIds: locationIds, cursor: cursor))
    }
}

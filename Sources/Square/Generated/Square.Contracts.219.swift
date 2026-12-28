import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct CatalogObject: Sendable {
        package let contract: SquareContracts.API
        package let catalogObjectId: String
    }
}

extension Square.Path {
    public func catalogObject(_ catalogObjectId: String) -> Square.Path.CatalogObject { .init(contract: contract, catalogObjectId: catalogObjectId) }
}

extension Square.Path.CatalogObject {
    public func get(locationIds: String? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.RetrieveInventoryCountResponse {
        try await self.contract.inventory.get(catalogObjectId: self.catalogObjectId, SquareContracts2.Inventory.Request.GetQuery(locationIds: locationIds, cursor: cursor))
    }
}

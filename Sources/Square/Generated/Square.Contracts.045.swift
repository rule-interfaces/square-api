import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Catalog {
    public struct ObjectStep: Sendable {
        package let contract: SquareContracts.API
        package let objectId: String
    }
}

extension Square.Path.Catalog {
    public func object(_ objectId: String) -> Square.Path.Catalog.ObjectStep { .init(contract: contract, objectId: objectId) }
}

extension Square.Path.Catalog.ObjectStep {
    public func get(includeRelatedObjects: Bool? = nil, catalogVersion: Int64? = nil, includeCategoryPathToRoot: Bool? = nil) async throws(Square.Failure) -> Square.RetrieveCatalogObjectResponse {
        try await self.contract.catalog.object.get(
            objectId: self.objectId,
            SquareContracts1.Catalog.Object.Request.GetQuery(includeRelatedObjects: includeRelatedObjects, catalogVersion: catalogVersion, includeCategoryPathToRoot: includeCategoryPathToRoot)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteCatalogObjectResponse { try await self.contract.catalog.object.delete(objectId: self.objectId) }
}

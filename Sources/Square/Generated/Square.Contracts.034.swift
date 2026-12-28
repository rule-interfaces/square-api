import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Catalog {
    public struct BatchRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var batchRetrieve: Square.Path.Catalog.BatchRetrieve { .init(contract: contract) }
}

extension Square.Path.Catalog.BatchRetrieve {
    public func create(
        objectIds: [String],
        includeRelatedObjects: Bool? = nil,
        catalogVersion: Int64? = nil,
        includeDeletedObjects: Bool? = nil,
        includeCategoryPathToRoot: Bool? = nil,
        includeOptions: Square.IncludeOptions? = nil
    ) async throws(Square.Failure) -> Square.BatchRetrieveCatalogObjectsResponse {
        try await self.contract.catalog.batchRetrieve.create(
            SquareContracts1.Catalog.BatchRetrieve.Request.Create(
                objectIds: objectIds,
                includeRelatedObjects: includeRelatedObjects,
                catalogVersion: catalogVersion,
                includeDeletedObjects: includeDeletedObjects,
                includeCategoryPathToRoot: includeCategoryPathToRoot,
                includeOptions: includeOptions
            )
        )
    }
}

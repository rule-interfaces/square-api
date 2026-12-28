import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.Catalog {
    public struct BatchDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var batchDelete: Square.Path.Catalog.BatchDelete { .init(contract: contract) }
}

extension Square.Path.Catalog.BatchDelete {
    public func create(objectIds: [String]) async throws(Square.Failure) -> Square.BatchDeleteCatalogObjectsResponse {
        try await self.contract.catalog.batchDelete.create(SquareContracts1.Catalog.BatchDelete.Request.Create(objectIds: objectIds))
    }
}

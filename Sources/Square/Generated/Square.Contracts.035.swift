import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct BatchUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var batchUpsert: Square.Path.Catalog.BatchUpsert { .init(contract: contract) }
}

extension Square.Path.Catalog.BatchUpsert {
    public func create(idempotencyKey: String, batches: [Square.CatalogObjectBatch]) async throws(Square.Failure) -> Square.BatchUpsertCatalogObjectsResponse {
        try await self.contract.catalog.batchUpsert.create(SquareContracts1.Catalog.BatchUpsert.Request.Create(idempotencyKey: idempotencyKey, batches: batches))
    }
}

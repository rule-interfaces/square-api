import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct Object: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var object: Square.Path.Catalog.Object { .init(contract: contract) }
}

extension Square.Path.Catalog.Object {
    public func upsert(idempotencyKey: String, object: Square.Indirect<Square.CatalogObject>) async throws(Square.Failure) -> Square.UpsertCatalogObjectResponse {
        try await self.contract.catalog.object.upsert(SquareContracts1.Catalog.Object.Request.Upsert(idempotencyKey: idempotencyKey, object: object))
    }
}

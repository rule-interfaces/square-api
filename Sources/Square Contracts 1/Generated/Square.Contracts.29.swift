public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchUpsert: BatchUpsert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.BatchUpsert.Request.Create) async throws(Square.Failure) -> Square.BatchUpsertCatalogObjectsResponse
        }
    }
}

extension SquareContracts1.Catalog.BatchUpsert: HTTP.Interface {}

extension SquareContracts1.Catalog.BatchUpsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/batch-upsert"
        HTTP.Body.json(SquareContracts1.Catalog.BatchUpsert.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.BatchUpsert {
    public enum Request {}
}

extension SquareContracts1.Catalog.BatchUpsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var batches: [Square.CatalogObjectBatch]

        public init(idempotencyKey: String, batches: [Square.CatalogObjectBatch]) {
            self.idempotencyKey = idempotencyKey
            self.batches = batches
        }
    }
}

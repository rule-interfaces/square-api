public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchDelete: BatchDelete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.BatchDelete.Request.Create) async throws(Square.Failure) -> Square.BatchDeleteCatalogObjectsResponse
        }
    }
}

extension SquareContracts1.Catalog.BatchDelete: HTTP.Interface {}

extension SquareContracts1.Catalog.BatchDelete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/batch-delete"
        HTTP.Body.json(SquareContracts1.Catalog.BatchDelete.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.BatchDelete {
    public enum Request {}
}

extension SquareContracts1.Catalog.BatchDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var objectIds: [String]

        public init(objectIds: [String]) {
            self.objectIds = objectIds
        }
    }
}

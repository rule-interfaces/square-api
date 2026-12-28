public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Object: Object.Interface, Sendable {
        public protocol Interface {
            func upsert(_ request: SquareContracts1.Catalog.Object.Request.Upsert) async throws(Square.Failure) -> Square.UpsertCatalogObjectResponse
            func get(objectId: String, _ query: SquareContracts1.Catalog.Object.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveCatalogObjectResponse
            func delete(objectId: String) async throws(Square.Failure) -> Square.DeleteCatalogObjectResponse
        }
    }
}

extension SquareContracts1.Catalog.Object: HTTP.Interface {}

extension SquareContracts1.Catalog.Object.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/object"
        HTTP.Body.json(SquareContracts1.Catalog.Object.Request.Upsert.self)
    }
}

extension SquareContracts1.Catalog.Object.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/catalog/object"
        \.objectId
        HTTP.Query.form(SquareContracts1.Catalog.Object.Request.GetQuery.self)
    }
}

extension SquareContracts1.Catalog.Object.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/catalog/object"
        \.objectId
    }
}

extension SquareContracts1.Catalog.Object {
    public enum Request {}
}

extension SquareContracts1.Catalog.Object.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var object: Square.Indirect<Square.CatalogObject>

        public init(idempotencyKey: String, object: Square.Indirect<Square.CatalogObject>) {
            self.idempotencyKey = idempotencyKey
            self.object = object
        }
    }
}

extension SquareContracts1.Catalog.Object.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeRelatedObjects: Bool?
        public var catalogVersion: Int64?
        public var includeCategoryPathToRoot: Bool?

        public init(includeRelatedObjects: Bool? = nil, catalogVersion: Int64? = nil, includeCategoryPathToRoot: Bool? = nil) {
            self.includeRelatedObjects = includeRelatedObjects
            self.catalogVersion = catalogVersion
            self.includeCategoryPathToRoot = includeCategoryPathToRoot
        }
    }
}

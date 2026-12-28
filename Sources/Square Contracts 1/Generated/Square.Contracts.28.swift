public import HTTP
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
    public struct BatchRetrieve: BatchRetrieve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.BatchRetrieve.Request.Create) async throws(Square.Failure) -> Square.BatchRetrieveCatalogObjectsResponse
        }
    }
}

extension SquareContracts1.Catalog.BatchRetrieve: HTTP.Interface {}

extension SquareContracts1.Catalog.BatchRetrieve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/batch-retrieve"
        HTTP.Body.json(SquareContracts1.Catalog.BatchRetrieve.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.BatchRetrieve {
    public enum Request {}
}

extension SquareContracts1.Catalog.BatchRetrieve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var objectIds: [String]
        public var includeRelatedObjects: Bool?
        public var catalogVersion: Int64?
        public var includeDeletedObjects: Bool?
        public var includeCategoryPathToRoot: Bool?
        public var includeOptions: Square.IncludeOptions?

        public init(
            objectIds: [String],
            includeRelatedObjects: Bool? = nil,
            catalogVersion: Int64? = nil,
            includeDeletedObjects: Bool? = nil,
            includeCategoryPathToRoot: Bool? = nil,
            includeOptions: Square.IncludeOptions? = nil
        ) {
            self.objectIds = objectIds
            self.includeRelatedObjects = includeRelatedObjects
            self.catalogVersion = catalogVersion
            self.includeDeletedObjects = includeDeletedObjects
            self.includeCategoryPathToRoot = includeCategoryPathToRoot
            self.includeOptions = includeOptions
        }
    }
}

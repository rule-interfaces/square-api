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

extension SquareContracts2.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributeDefinitions: CustomAttributeDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery) async throws(Square.Failure) -> Square.ListLocationCustomAttributeDefinitionsResponse
            func create(_ request: SquareContracts2.Locations.CustomAttributeDefinitions.Request.Create) async throws(Square.Failure) -> Square.CreateLocationCustomAttributeDefinitionResponse
            func get(
                key: String,
                _ query: SquareContracts2.Locations.CustomAttributeDefinitions.Request.GetQuery
            ) async throws(Square.Failure) -> Square.RetrieveLocationCustomAttributeDefinitionResponse
            func update(
                key: String,
                _ request: SquareContracts2.Locations.CustomAttributeDefinitions.Request.Update
            ) async throws(Square.Failure) -> Square.UpdateLocationCustomAttributeDefinitionResponse
            func delete(key: String) async throws(Square.Failure) -> Square.DeleteLocationCustomAttributeDefinitionResponse
        }
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions: HTTP.Interface {}

extension SquareContracts2.Locations.CustomAttributeDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/locations/custom-attribute-definitions"
        HTTP.Query.form(SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery.self)
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations/custom-attribute-definitions"
        HTTP.Body.json(SquareContracts2.Locations.CustomAttributeDefinitions.Request.Create.self)
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/locations/custom-attribute-definitions"
        \.key
        HTTP.Query.form(SquareContracts2.Locations.CustomAttributeDefinitions.Request.GetQuery.self)
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/locations/custom-attribute-definitions"
        \.key
        HTTP.Body.json(SquareContracts2.Locations.CustomAttributeDefinitions.Request.Update.self)
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/locations/custom-attribute-definitions"
        \.key
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions {
    public enum Request {}
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var visibilityFilter: SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter?
        public var limit: Int64?
        public var cursor: String?

        public init(visibilityFilter: SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.visibilityFilter = visibilityFilter
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinition: Square.CustomAttributeDefinition
        public var idempotencyKey: String?

        public init(customAttributeDefinition: Square.CustomAttributeDefinition, idempotencyKey: String? = nil) {
            self.customAttributeDefinition = customAttributeDefinition
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinition: Square.CustomAttributeDefinition
        public var idempotencyKey: String?

        public init(customAttributeDefinition: Square.CustomAttributeDefinition, idempotencyKey: String? = nil) {
            self.customAttributeDefinition = customAttributeDefinition
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter {
    public var description: String { rawValue }
}

extension SquareContracts2.Locations.CustomAttributeDefinitions.Request.ListQuery {
    public enum VisibilityFilter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case read = "READ"
        case readWrite = "READ_WRITE"
    }
}

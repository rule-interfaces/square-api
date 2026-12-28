public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: SquareContracts2.Locations.CustomAttributes.BulkDelete { get }
            var bulkUpsert: SquareContracts2.Locations.CustomAttributes.BulkUpsert { get }
            func list(locationId: String, _ query: SquareContracts2.Locations.CustomAttributes.Request.ListQuery) async throws(Square.Failure) -> Square.ListLocationCustomAttributesResponse
            func get(
                locationId: String,
                key: String,
                _ query: SquareContracts2.Locations.CustomAttributes.Request.GetQuery
            ) async throws(Square.Failure) -> Square.RetrieveLocationCustomAttributeResponse
            func upsert(
                locationId: String,
                key: String,
                _ request: SquareContracts2.Locations.CustomAttributes.Request.Upsert
            ) async throws(Square.Failure) -> Square.UpsertLocationCustomAttributeResponse
            func delete(locationId: String, key: String) async throws(Square.Failure) -> Square.DeleteLocationCustomAttributeResponse
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes: HTTP.Interface {}

extension SquareContracts2.Locations.CustomAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/locations/custom-attribute-definitions/{}")
        "v2/locations"
        \.locationId
        "custom-attributes"
        HTTP.Query.form(SquareContracts2.Locations.CustomAttributes.Request.ListQuery.self)
    }
}

extension SquareContracts2.Locations.CustomAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/locations"
        \.locationId
        "custom-attributes"
        \.key
        HTTP.Query.form(SquareContracts2.Locations.CustomAttributes.Request.GetQuery.self)
    }
}

extension SquareContracts2.Locations.CustomAttributes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations"
        \.locationId
        "custom-attributes"
        \.key
        HTTP.Body.json(SquareContracts2.Locations.CustomAttributes.Request.Upsert.self)
    }
}

extension SquareContracts2.Locations.CustomAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/locations"
        \.locationId
        "custom-attributes"
        \.key
    }
}

extension SquareContracts2.Locations.CustomAttributes {
    public enum Request {}
}

extension SquareContracts2.Locations.CustomAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var visibilityFilter: SquareContracts2.Locations.CustomAttributes.Request.ListQuery.VisibilityFilter?
        public var limit: Int64?
        public var cursor: String?
        public var withDefinitions: Bool?

        public init(visibilityFilter: SquareContracts2.Locations.CustomAttributes.Request.ListQuery.VisibilityFilter? = nil, limit: Int64? = nil, cursor: String? = nil, withDefinitions: Bool? = nil) {
            self.visibilityFilter = visibilityFilter
            self.limit = limit
            self.cursor = cursor
            self.withDefinitions = withDefinitions
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withDefinition: Bool?
        public var version: Int64?

        public init(withDefinition: Bool? = nil, version: Int64? = nil) {
            self.withDefinition = withDefinition
            self.version = version
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var customAttribute: Square.CustomAttribute
        public var idempotencyKey: String?

        public init(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) {
            self.customAttribute = customAttribute
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes.Request.ListQuery.VisibilityFilter {
    public var description: String { rawValue }
}

extension SquareContracts2.Locations.CustomAttributes.Request.ListQuery {
    public enum VisibilityFilter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case read = "READ"
        case readWrite = "READ_WRITE"
    }
}

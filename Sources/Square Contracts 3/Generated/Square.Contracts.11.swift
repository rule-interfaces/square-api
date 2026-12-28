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

extension SquareContracts3.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: SquareContracts3.Orders.CustomAttributes.BulkDelete { get }
            var bulkUpsert: SquareContracts3.Orders.CustomAttributes.BulkUpsert { get }
            func list(orderId: String, _ query: SquareContracts3.Orders.CustomAttributes.Request.ListQuery) async throws(Square.Failure) -> Square.ListOrderCustomAttributesResponse
            func get(
                orderId: String,
                customAttributeKey: String,
                _ query: SquareContracts3.Orders.CustomAttributes.Request.GetQuery
            ) async throws(Square.Failure) -> Square.RetrieveOrderCustomAttributeResponse
            func upsert(
                orderId: String,
                customAttributeKey: String,
                _ request: SquareContracts3.Orders.CustomAttributes.Request.Upsert
            ) async throws(Square.Failure) -> Square.UpsertOrderCustomAttributeResponse
            func delete(orderId: String, customAttributeKey: String) async throws(Square.Failure) -> Square.DeleteOrderCustomAttributeResponse
        }
    }
}

extension SquareContracts3.Orders.CustomAttributes: HTTP.Interface {}

extension SquareContracts3.Orders.CustomAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/orders/custom-attribute-definitions/{}")
        "v2/orders"
        \.orderId
        "custom-attributes"
        HTTP.Query.form(SquareContracts3.Orders.CustomAttributes.Request.ListQuery.self)
    }
}

extension SquareContracts3.Orders.CustomAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders"
        \.orderId
        "custom-attributes"
        \.customAttributeKey
        HTTP.Query.form(SquareContracts3.Orders.CustomAttributes.Request.GetQuery.self)
    }
}

extension SquareContracts3.Orders.CustomAttributes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders"
        \.orderId
        "custom-attributes"
        \.customAttributeKey
        HTTP.Body.json(SquareContracts3.Orders.CustomAttributes.Request.Upsert.self)
    }
}

extension SquareContracts3.Orders.CustomAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/orders"
        \.orderId
        "custom-attributes"
        \.customAttributeKey
    }
}

extension SquareContracts3.Orders.CustomAttributes {
    public enum Request {}
}

extension SquareContracts3.Orders.CustomAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var visibilityFilter: SquareContracts3.Orders.CustomAttributes.Request.ListQuery.VisibilityFilter?
        public var cursor: String?
        public var limit: Int64?
        public var withDefinitions: Bool?

        public init(visibilityFilter: SquareContracts3.Orders.CustomAttributes.Request.ListQuery.VisibilityFilter? = nil, cursor: String? = nil, limit: Int64? = nil, withDefinitions: Bool? = nil) {
            self.visibilityFilter = visibilityFilter
            self.cursor = cursor
            self.limit = limit
            self.withDefinitions = withDefinitions
        }
    }
}

extension SquareContracts3.Orders.CustomAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?
        public var withDefinition: Bool?

        public init(version: Int64? = nil, withDefinition: Bool? = nil) {
            self.version = version
            self.withDefinition = withDefinition
        }
    }
}

extension SquareContracts3.Orders.CustomAttributes.Request {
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

extension SquareContracts3.Orders.CustomAttributes.Request.ListQuery.VisibilityFilter {
    public var description: String { rawValue }
}

extension SquareContracts3.Orders.CustomAttributes.Request.ListQuery {
    public enum VisibilityFilter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case read = "READ"
        case readWrite = "READ_WRITE"
    }
}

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

extension SquareContracts3.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributeDefinitions: CustomAttributeDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery) async throws(Square.Failure) -> Square.ListOrderCustomAttributeDefinitionsResponse
            func create(_ request: SquareContracts3.Orders.CustomAttributeDefinitions.Request.Create) async throws(Square.Failure) -> Square.CreateOrderCustomAttributeDefinitionResponse
            func get(key: String, _ query: SquareContracts3.Orders.CustomAttributeDefinitions.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveOrderCustomAttributeDefinitionResponse
            func update(key: String, _ request: SquareContracts3.Orders.CustomAttributeDefinitions.Request.Update) async throws(Square.Failure) -> Square.UpdateOrderCustomAttributeDefinitionResponse
            func delete(key: String) async throws(Square.Failure) -> Square.DeleteOrderCustomAttributeDefinitionResponse
        }
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions: HTTP.Interface {}

extension SquareContracts3.Orders.CustomAttributeDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders/custom-attribute-definitions"
        HTTP.Query.form(SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery.self)
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders/custom-attribute-definitions"
        HTTP.Body.json(SquareContracts3.Orders.CustomAttributeDefinitions.Request.Create.self)
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders/custom-attribute-definitions"
        \.key
        HTTP.Query.form(SquareContracts3.Orders.CustomAttributeDefinitions.Request.GetQuery.self)
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/orders/custom-attribute-definitions"
        \.key
        HTTP.Body.json(SquareContracts3.Orders.CustomAttributeDefinitions.Request.Update.self)
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/orders/custom-attribute-definitions"
        \.key
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions {
    public enum Request {}
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var visibilityFilter: SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter?
        public var cursor: String?
        public var limit: Int64?

        public init(visibilityFilter: SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.visibilityFilter = visibilityFilter
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request {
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

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request {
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

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery.VisibilityFilter {
    public var description: String { rawValue }
}

extension SquareContracts3.Orders.CustomAttributeDefinitions.Request.ListQuery {
    public enum VisibilityFilter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case read = "READ"
        case readWrite = "READ_WRITE"
    }
}

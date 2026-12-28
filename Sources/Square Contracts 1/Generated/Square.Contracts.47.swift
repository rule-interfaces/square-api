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

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            var bulkUpsert: SquareContracts1.Customers.CustomAttributes.BulkUpsert { get }
            func list(customerId: String, _ query: SquareContracts1.Customers.CustomAttributes.Request.ListQuery) async throws(Square.Failure) -> Square.ListCustomerCustomAttributesResponse
            func get(
                customerId: String,
                key: String,
                _ query: SquareContracts1.Customers.CustomAttributes.Request.GetQuery
            ) async throws(Square.Failure) -> Square.RetrieveCustomerCustomAttributeResponse
            func upsert(
                customerId: String,
                key: String,
                _ request: SquareContracts1.Customers.CustomAttributes.Request.Upsert
            ) async throws(Square.Failure) -> Square.UpsertCustomerCustomAttributeResponse
            func delete(customerId: String, key: String) async throws(Square.Failure) -> Square.DeleteCustomerCustomAttributeResponse
        }
    }
}

extension SquareContracts1.Customers.CustomAttributes: HTTP.Interface {}

extension SquareContracts1.Customers.CustomAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/customers/custom-attribute-definitions/{}", "v2/customers/groups/{}", "v2/customers/segments/{}")
        "v2/customers"
        \.customerId
        "custom-attributes"
        HTTP.Query.form(SquareContracts1.Customers.CustomAttributes.Request.ListQuery.self)
    }
}

extension SquareContracts1.Customers.CustomAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers"
        \.customerId
        "custom-attributes"
        \.key
        HTTP.Query.form(SquareContracts1.Customers.CustomAttributes.Request.GetQuery.self)
    }
}

extension SquareContracts1.Customers.CustomAttributes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers"
        \.customerId
        "custom-attributes"
        \.key
        HTTP.Body.json(SquareContracts1.Customers.CustomAttributes.Request.Upsert.self)
    }
}

extension SquareContracts1.Customers.CustomAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/customers"
        \.customerId
        "custom-attributes"
        \.key
    }
}

extension SquareContracts1.Customers.CustomAttributes {
    public enum Request {}
}

extension SquareContracts1.Customers.CustomAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var withDefinitions: Bool?

        public init(limit: Int64? = nil, cursor: String? = nil, withDefinitions: Bool? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.withDefinitions = withDefinitions
        }
    }
}

extension SquareContracts1.Customers.CustomAttributes.Request {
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

extension SquareContracts1.Customers.CustomAttributes.Request {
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

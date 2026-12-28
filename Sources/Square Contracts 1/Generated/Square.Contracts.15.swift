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

extension SquareContracts1.Bookings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributeDefinitions: CustomAttributeDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Bookings.CustomAttributeDefinitions.Request.ListQuery) async throws(Square.Failure) -> Square.ListBookingCustomAttributeDefinitionsResponse
            func create(_ request: SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Create) async throws(Square.Failure) -> Square.CreateBookingCustomAttributeDefinitionResponse
            func get(
                key: String,
                _ query: SquareContracts1.Bookings.CustomAttributeDefinitions.Request.GetQuery
            ) async throws(Square.Failure) -> Square.RetrieveBookingCustomAttributeDefinitionResponse
            func update(
                key: String,
                _ request: SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Update
            ) async throws(Square.Failure) -> Square.UpdateBookingCustomAttributeDefinitionResponse
            func delete(key: String) async throws(Square.Failure) -> Square.DeleteBookingCustomAttributeDefinitionResponse
        }
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions: HTTP.Interface {}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/custom-attribute-definitions"
        HTTP.Query.form(SquareContracts1.Bookings.CustomAttributeDefinitions.Request.ListQuery.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings/custom-attribute-definitions"
        HTTP.Body.json(SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Create.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/custom-attribute-definitions"
        \.key
        HTTP.Query.form(SquareContracts1.Bookings.CustomAttributeDefinitions.Request.GetQuery.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/bookings/custom-attribute-definitions"
        \.key
        HTTP.Body.json(SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Update.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/bookings/custom-attribute-definitions"
        \.key
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions {
    public enum Request {}
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Request {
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

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts1.Bookings.CustomAttributeDefinitions.Request {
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

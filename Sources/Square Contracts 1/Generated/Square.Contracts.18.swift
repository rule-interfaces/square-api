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

extension SquareContracts1.Bookings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: SquareContracts1.Bookings.CustomAttributes.BulkDelete { get }
            var bulkUpsert: SquareContracts1.Bookings.CustomAttributes.BulkUpsert { get }
            func list(bookingId: String, _ query: SquareContracts1.Bookings.CustomAttributes.Request.ListQuery) async throws(Square.Failure) -> Square.ListBookingCustomAttributesResponse
            func get(bookingId: String, key: String, _ query: SquareContracts1.Bookings.CustomAttributes.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveBookingCustomAttributeResponse
            func upsert(
                bookingId: String,
                key: String,
                _ request: SquareContracts1.Bookings.CustomAttributes.Request.Upsert
            ) async throws(Square.Failure) -> Square.UpsertBookingCustomAttributeResponse
            func delete(bookingId: String, key: String) async throws(Square.Failure) -> Square.DeleteBookingCustomAttributeResponse
        }
    }
}

extension SquareContracts1.Bookings.CustomAttributes: HTTP.Interface {}

extension SquareContracts1.Bookings.CustomAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/bookings/custom-attribute-definitions/{}", "v2/bookings/location-booking-profiles/{}", "v2/bookings/team-member-booking-profiles/{}")
        "v2/bookings"
        \.bookingId
        "custom-attributes"
        HTTP.Query.form(SquareContracts1.Bookings.CustomAttributes.Request.ListQuery.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings"
        \.bookingId
        "custom-attributes"
        \.key
        HTTP.Query.form(SquareContracts1.Bookings.CustomAttributes.Request.GetQuery.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/bookings"
        \.bookingId
        "custom-attributes"
        \.key
        HTTP.Body.json(SquareContracts1.Bookings.CustomAttributes.Request.Upsert.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/bookings"
        \.bookingId
        "custom-attributes"
        \.key
    }
}

extension SquareContracts1.Bookings.CustomAttributes {
    public enum Request {}
}

extension SquareContracts1.Bookings.CustomAttributes.Request {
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

extension SquareContracts1.Bookings.CustomAttributes.Request {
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

extension SquareContracts1.Bookings.CustomAttributes.Request {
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

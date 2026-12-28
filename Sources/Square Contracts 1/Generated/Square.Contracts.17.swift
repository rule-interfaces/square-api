public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Bookings.CustomAttributes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkUpsert: BulkUpsert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Request.Create) async throws(Square.Failure) -> Square.BulkUpsertBookingCustomAttributesResponse
        }
    }
}

extension SquareContracts1.Bookings.CustomAttributes.BulkUpsert: HTTP.Interface {}

extension SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings/custom-attributes/bulk-upsert"
        HTTP.Body.json(SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Request.Create.self)
    }
}

extension SquareContracts1.Bookings.CustomAttributes.BulkUpsert {
    public enum Request {}
}

extension SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BookingCustomAttributeUpsertRequest]

        public init(values: [String: Square.BookingCustomAttributeUpsertRequest]) {
            self.values = values
        }
    }
}

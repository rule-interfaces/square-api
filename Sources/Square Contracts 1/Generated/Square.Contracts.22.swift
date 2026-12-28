public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookings: Bookings.Interface, Sendable {
        public protocol Interface {
            var availability: SquareContracts1.Bookings.Availability { get }
            var bulkRetrieve: SquareContracts1.Bookings.BulkRetrieve { get }
            var businessBookingProfile: SquareContracts1.Bookings.BusinessBookingProfile { get }
            var customAttributeDefinitions: SquareContracts1.Bookings.CustomAttributeDefinitions { get }
            var customAttributes: SquareContracts1.Bookings.CustomAttributes { get }
            var locationBookingProfiles: SquareContracts1.Bookings.LocationBookingProfiles { get }
            var teamMemberBookingProfiles: SquareContracts1.Bookings.TeamMemberBookingProfiles { get }
            func list(_ query: SquareContracts1.Bookings.Request.ListQuery) async throws(Square.Failure) -> Square.ListBookingsResponse
            func create(_ request: SquareContracts1.Bookings.Request.Create) async throws(Square.Failure) -> Square.CreateBookingResponse
            func get(bookingId: String) async throws(Square.Failure) -> Square.RetrieveBookingResponse
            func update(bookingId: String, _ request: SquareContracts1.Bookings.Request.Update) async throws(Square.Failure) -> Square.UpdateBookingResponse
            func cancel(bookingId: String, _ request: SquareContracts1.Bookings.Request.Cancel) async throws(Square.Failure) -> Square.CancelBookingResponse
        }
    }
}

extension SquareContracts1.Bookings: HTTP.Interface {}

extension SquareContracts1.Bookings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings"
        HTTP.Query.form(SquareContracts1.Bookings.Request.ListQuery.self)
    }
}

extension SquareContracts1.Bookings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings"
        HTTP.Body.json(SquareContracts1.Bookings.Request.Create.self)
    }
}

extension SquareContracts1.Bookings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/bookings/business-booking-profile", "v2/bookings/custom-attribute-definitions", "v2/bookings/location-booking-profiles", "v2/bookings/team-member-booking-profiles")
        "v2/bookings"
        \.bookingId
    }
}

extension SquareContracts1.Bookings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/bookings"
        \.bookingId
        HTTP.Body.json(SquareContracts1.Bookings.Request.Update.self)
    }
}

extension SquareContracts1.Bookings.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bookings"
        \.bookingId
        "cancel"
        HTTP.Body.json(SquareContracts1.Bookings.Request.Cancel.self)
    }
}

extension SquareContracts1.Bookings {
    public enum Request {}
}

extension SquareContracts1.Bookings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var customerId: String?
        public var teamMemberId: String?
        public var locationId: String?
        public var startAtMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startAtMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            customerId: String? = nil,
            teamMemberId: String? = nil,
            locationId: String? = nil,
            startAtMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startAtMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.customerId = customerId
            self.teamMemberId = teamMemberId
            self.locationId = locationId
            self.startAtMin = startAtMin
            self.startAtMax = startAtMax
        }
    }
}

extension SquareContracts1.Bookings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var booking: Square.Booking
        public var idempotencyKey: String?

        public init(booking: Square.Booking, idempotencyKey: String? = nil) {
            self.booking = booking
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts1.Bookings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var booking: Square.Booking
        public var idempotencyKey: String?

        public init(booking: Square.Booking, idempotencyKey: String? = nil) {
            self.booking = booking
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts1.Bookings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var bookingVersion: Int64?

        public init(idempotencyKey: String? = nil, bookingVersion: Int64? = nil) {
            self.idempotencyKey = idempotencyKey
            self.bookingVersion = bookingVersion
        }
    }
}

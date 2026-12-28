public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var customAttributeDefinitions: SquareContracts2.Locations.CustomAttributeDefinitions { get }
            var customAttributes: SquareContracts2.Locations.CustomAttributes { get }
            var transactions: SquareContracts2.Locations.Transactions { get }
            func list() async throws(Square.Failure) -> Square.ListLocationsResponse
            func create(_ request: SquareContracts2.Locations.Request.Create) async throws(Square.Failure) -> Square.CreateLocationResponse
            func get(locationId: String) async throws(Square.Failure) -> Square.RetrieveLocationResponse
            func update(locationId: String, _ request: SquareContracts2.Locations.Request.Update) async throws(Square.Failure) -> Square.UpdateLocationResponse
            func checkouts(locationId: String, _ request: SquareContracts2.Locations.Request.Checkouts) async throws(Square.Failure) -> Square.CreateCheckoutResponse
        }
    }
}

extension SquareContracts2.Locations: HTTP.Interface {}

extension SquareContracts2.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/locations"
    }
}

extension SquareContracts2.Locations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations"
        HTTP.Body.json(SquareContracts2.Locations.Request.Create.self)
    }
}

extension SquareContracts2.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/locations/custom-attribute-definitions")
        "v2/locations"
        \.locationId
    }
}

extension SquareContracts2.Locations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/locations"
        \.locationId
        HTTP.Body.json(SquareContracts2.Locations.Request.Update.self)
    }
}

extension SquareContracts2.Locations.Checkouts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations"
        \.locationId
        "checkouts"
        HTTP.Body.json(SquareContracts2.Locations.Request.Checkouts.self)
    }
}

extension SquareContracts2.Locations {
    public enum Request {}
}

extension SquareContracts2.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var location: Square.Location?

        @inline(never)
        public init(location: Square.Location? = nil) {
            self.location = location
        }
    }
}

extension SquareContracts2.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var location: Square.Location?

        @inline(never)
        public init(location: Square.Location? = nil) {
            self.location = location
        }
    }
}

extension SquareContracts2.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checkouts: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var order: Square.CreateOrderRequest
        public var askForShippingAddress: Bool?
        public var merchantSupportEmail: String?
        public var prePopulateBuyerEmail: String?
        public var prePopulateShippingAddress: Square.Address?
        public var redirectUrl: String?
        public var additionalRecipients: [Square.ChargeRequestAdditionalRecipient]?
        public var note: String?

        @inline(never)
        public init(
            idempotencyKey: String,
            order: Square.CreateOrderRequest,
            askForShippingAddress: Bool? = nil,
            merchantSupportEmail: String? = nil,
            prePopulateBuyerEmail: String? = nil,
            prePopulateShippingAddress: Square.Address? = nil,
            redirectUrl: String? = nil,
            additionalRecipients: [Square.ChargeRequestAdditionalRecipient]? = nil,
            note: String? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.order = order
            self.askForShippingAddress = askForShippingAddress
            self.merchantSupportEmail = merchantSupportEmail
            self.prePopulateBuyerEmail = prePopulateBuyerEmail
            self.prePopulateShippingAddress = prePopulateShippingAddress
            self.redirectUrl = redirectUrl
            self.additionalRecipients = additionalRecipients
            self.note = note
        }
    }
}

public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var bulkRetrieve: SquareContracts1.Channels.BulkRetrieve { get }
            func list(_ query: SquareContracts1.Channels.Request.ListQuery) async throws(Square.Failure) -> Square.ListChannelsResponse
            func get(channelId: String) async throws(Square.Failure) -> Square.RetrieveChannelResponse
        }
    }
}

extension SquareContracts1.Channels: HTTP.Interface {}

extension SquareContracts1.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/channels"
        HTTP.Query.form(SquareContracts1.Channels.Request.ListQuery.self)
    }
}

extension SquareContracts1.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/channels"
        \.channelId
    }
}

extension SquareContracts1.Channels {
    public enum Request {}
}

extension SquareContracts1.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var referenceType: SquareContracts1.Channels.Request.ListQuery.ReferenceType?
        public var referenceId: String?
        public var status: SquareContracts1.Channels.Request.ListQuery.Status?
        public var cursor: String?
        public var limit: Int64?

        public init(
            referenceType: SquareContracts1.Channels.Request.ListQuery.ReferenceType? = nil,
            referenceId: String? = nil,
            status: SquareContracts1.Channels.Request.ListQuery.Status? = nil,
            cursor: String? = nil,
            limit: Int64? = nil
        ) {
            self.referenceType = referenceType
            self.referenceId = referenceId
            self.status = status
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts1.Channels.Request.ListQuery.ReferenceType {
    public var description: String { rawValue }
}

extension SquareContracts1.Channels.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension SquareContracts1.Channels.Request.ListQuery {
    public enum ReferenceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknownType = "UNKNOWN_TYPE"
        case location = "LOCATION"
        case firstPartyIntegration = "FIRST_PARTY_INTEGRATION"
        case oauthApplication = "OAUTH_APPLICATION"
        case onlineSite = "ONLINE_SITE"
        case onlineCheckout = "ONLINE_CHECKOUT"
        case invoice = "INVOICE"
        case giftCard = "GIFT_CARD"
        case giftCardMarketplace = "GIFT_CARD_MARKETPLACE"
        case recurringSubscription = "RECURRING_SUBSCRIPTION"
        case onlineBookingFlow = "ONLINE_BOOKING_FLOW"
        case squareAssistant = "SQUARE_ASSISTANT"
        case cashLocal = "CASH_LOCAL"
        case pointOfSale = "POINT_OF_SALE"
        case kiosk = "KIOSK"
    }
}

extension SquareContracts1.Channels.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case inactive = "INACTIVE"
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Square.Reference.TypeValue?
        public var id: String?

        public init(type: Square.Reference.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Square.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_TYPE": .unknownType
            case "LOCATION": .location
            case "FIRST_PARTY_INTEGRATION": .firstPartyIntegration
            case "OAUTH_APPLICATION": .oauthApplication
            case "ONLINE_SITE": .onlineSite
            case "ONLINE_CHECKOUT": .onlineCheckout
            case "INVOICE": .invoice
            case "GIFT_CARD": .giftCard
            case "GIFT_CARD_MARKETPLACE": .giftCardMarketplace
            case "RECURRING_SUBSCRIPTION": .recurringSubscription
            case "ONLINE_BOOKING_FLOW": .onlineBookingFlow
            case "SQUARE_ASSISTANT": .squareAssistant
            case "CASH_LOCAL": .cashLocal
            case "POINT_OF_SALE": .pointOfSale
            case "KIOSK": .kiosk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownType: "UNKNOWN_TYPE"
        case .location: "LOCATION"
        case .firstPartyIntegration: "FIRST_PARTY_INTEGRATION"
        case .oauthApplication: "OAUTH_APPLICATION"
        case .onlineSite: "ONLINE_SITE"
        case .onlineCheckout: "ONLINE_CHECKOUT"
        case .invoice: "INVOICE"
        case .giftCard: "GIFT_CARD"
        case .giftCardMarketplace: "GIFT_CARD_MARKETPLACE"
        case .recurringSubscription: "RECURRING_SUBSCRIPTION"
        case .onlineBookingFlow: "ONLINE_BOOKING_FLOW"
        case .squareAssistant: "SQUARE_ASSISTANT"
        case .cashLocal: "CASH_LOCAL"
        case .pointOfSale: "POINT_OF_SALE"
        case .kiosk: "KIOSK"
        case .other(let value): value
        }
    }
}

extension Square.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownType
        case location
        case firstPartyIntegration
        case oauthApplication
        case onlineSite
        case onlineCheckout
        case invoice
        case giftCard
        case giftCardMarketplace
        case recurringSubscription
        case onlineBookingFlow
        case squareAssistant
        case cashLocal
        case pointOfSale
        case kiosk
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEventInfo: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        public var code: Square.SubscriptionEventInfo.Code?

        public init(detail: String? = nil, code: Square.SubscriptionEventInfo.Code? = nil) {
            self.detail = detail
            self.code = code
        }
    }
}

extension Square.SubscriptionEventInfo.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCATION_NOT_ACTIVE": .locationNotActive
            case "LOCATION_CANNOT_ACCEPT_PAYMENT": .locationCannotAcceptPayment
            case "CUSTOMER_DELETED": .customerDeleted
            case "CUSTOMER_NO_EMAIL": .customerNoEmail
            case "CUSTOMER_NO_NAME": .customerNoName
            case "USER_PROVIDED": .userProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .locationNotActive: "LOCATION_NOT_ACTIVE"
        case .locationCannotAcceptPayment: "LOCATION_CANNOT_ACCEPT_PAYMENT"
        case .customerDeleted: "CUSTOMER_DELETED"
        case .customerNoEmail: "CUSTOMER_NO_EMAIL"
        case .customerNoName: "CUSTOMER_NO_NAME"
        case .userProvided: "USER_PROVIDED"
        case .other(let value): value
        }
    }
}

extension Square.SubscriptionEventInfo {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case locationNotActive
        case locationCannotAcceptPayment
        case customerDeleted
        case customerNoEmail
        case customerNoName
        case userProvided
        case other(String)
    }
}

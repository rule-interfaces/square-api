public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutOptions: Hashable, Sendable, JSON.Coded {
        public var allowTipping: Bool?
        public var customFields: [Square.CustomField]?
        public var subscriptionPlanId: String?
        public var redirectUrl: String?
        public var merchantSupportEmail: String?
        public var askForShippingAddress: Bool?
        public var acceptedPaymentMethods: Square.AcceptedPaymentMethods?
        public var appFeeMoney: Square.Money?
        public var shippingFee: Square.ShippingFee?
        public var enableCoupon: Bool?
        public var enableLoyalty: Bool?
        public var phoneCollection: Square.CheckoutOptions.PhoneCollection?

        public init(
            allowTipping: Bool? = nil,
            customFields: [Square.CustomField]? = nil,
            subscriptionPlanId: String? = nil,
            redirectUrl: String? = nil,
            merchantSupportEmail: String? = nil,
            askForShippingAddress: Bool? = nil,
            acceptedPaymentMethods: Square.AcceptedPaymentMethods? = nil,
            appFeeMoney: Square.Money? = nil,
            shippingFee: Square.ShippingFee? = nil,
            enableCoupon: Bool? = nil,
            enableLoyalty: Bool? = nil,
            phoneCollection: Square.CheckoutOptions.PhoneCollection? = nil
        ) {
            self.allowTipping = allowTipping
            self.customFields = customFields
            self.subscriptionPlanId = subscriptionPlanId
            self.redirectUrl = redirectUrl
            self.merchantSupportEmail = merchantSupportEmail
            self.askForShippingAddress = askForShippingAddress
            self.acceptedPaymentMethods = acceptedPaymentMethods
            self.appFeeMoney = appFeeMoney
            self.shippingFee = shippingFee
            self.enableCoupon = enableCoupon
            self.enableLoyalty = enableLoyalty
            self.phoneCollection = phoneCollection
        }
    }
}

extension Square.CheckoutOptions.PhoneCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRED": .required
            case "OPTIONAL": .optional
            case "HIDDEN": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "REQUIRED"
        case .optional: "OPTIONAL"
        case .hidden: "HIDDEN"
        case .other(let value): value
        }
    }
}

extension Square.CheckoutOptions {
    public enum PhoneCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case hidden
        case other(String)
    }
}

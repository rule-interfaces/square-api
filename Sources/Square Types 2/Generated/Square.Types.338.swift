public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPricing: Hashable, Sendable, JSON.Coded {
        public var type: Square.SubscriptionPricing.TypeValue?
        public var discountIds: [String]?
        public var priceMoney: Square.Money?

        public init(type: Square.SubscriptionPricing.TypeValue? = nil, discountIds: [String]? = nil, priceMoney: Square.Money? = nil) {
            self.type = type
            self.discountIds = discountIds
            self.priceMoney = priceMoney
        }
    }
}

extension Square.SubscriptionPricing.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATIC": .`static`
            case "RELATIVE": .relative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "STATIC"
        case .relative: "RELATIVE"
        case .other(let value): value
        }
    }
}

extension Square.SubscriptionPricing {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case relative
        case other(String)
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogPricingRule: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var timePeriodIds: [String]?
        public var discountId: String?
        public var matchProductsId: String?
        public var applyProductsId: String?
        public var excludeProductsId: String?
        public var validFromDate: String?
        public var validFromLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validUntilDate: String?
        public var validUntilLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var excludeStrategy: Square.CatalogPricingRule.ExcludeStrategy?
        public var minimumOrderSubtotalMoney: Square.Money?
        public var customerGroupIdsAny: [String]?

        public init(
            name: String? = nil,
            timePeriodIds: [String]? = nil,
            discountId: String? = nil,
            matchProductsId: String? = nil,
            applyProductsId: String? = nil,
            excludeProductsId: String? = nil,
            validFromDate: String? = nil,
            validFromLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntilDate: String? = nil,
            validUntilLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludeStrategy: Square.CatalogPricingRule.ExcludeStrategy? = nil,
            minimumOrderSubtotalMoney: Square.Money? = nil,
            customerGroupIdsAny: [String]? = nil
        ) {
            self.name = name
            self.timePeriodIds = timePeriodIds
            self.discountId = discountId
            self.matchProductsId = matchProductsId
            self.applyProductsId = applyProductsId
            self.excludeProductsId = excludeProductsId
            self.validFromDate = validFromDate
            self.validFromLocalTime = validFromLocalTime
            self.validUntilDate = validUntilDate
            self.validUntilLocalTime = validUntilLocalTime
            self.excludeStrategy = excludeStrategy
            self.minimumOrderSubtotalMoney = minimumOrderSubtotalMoney
            self.customerGroupIdsAny = customerGroupIdsAny
        }
    }
}

extension Square.CatalogPricingRule.ExcludeStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEAST_EXPENSIVE": .leastExpensive
            case "MOST_EXPENSIVE": .mostExpensive
            case "MOST_EXPENSIVE_LOWEST_VALUE": .mostExpensiveLowestValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .leastExpensive: "LEAST_EXPENSIVE"
        case .mostExpensive: "MOST_EXPENSIVE"
        case .mostExpensiveLowestValue: "MOST_EXPENSIVE_LOWEST_VALUE"
        case .other(let value): value
        }
    }
}

extension Square.CatalogPricingRule {
    public enum ExcludeStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case leastExpensive
        case mostExpensive
        case mostExpensiveLowestValue
        case other(String)
    }
}

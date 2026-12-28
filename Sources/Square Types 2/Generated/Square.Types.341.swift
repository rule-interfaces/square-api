public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramAccrualRuleSpendData: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var taxMode: Square.LoyaltyProgramAccrualRuleSpendData.TaxMode
        public var excludedCategoryIds: [String]?
        public var excludedItemVariationIds: [String]?

        public init(amountMoney: Square.Money, taxMode: Square.LoyaltyProgramAccrualRuleSpendData.TaxMode, excludedCategoryIds: [String]? = nil, excludedItemVariationIds: [String]? = nil) {
            self.amountMoney = amountMoney
            self.taxMode = taxMode
            self.excludedCategoryIds = excludedCategoryIds
            self.excludedItemVariationIds = excludedItemVariationIds
        }
    }
}

extension Square.LoyaltyProgramAccrualRuleSpendData.TaxMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BEFORE_TAX": .beforeTax
            case "AFTER_TAX": .afterTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beforeTax: "BEFORE_TAX"
        case .afterTax: "AFTER_TAX"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyProgramAccrualRuleSpendData {
    public enum TaxMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beforeTax
        case afterTax
        case other(String)
    }
}

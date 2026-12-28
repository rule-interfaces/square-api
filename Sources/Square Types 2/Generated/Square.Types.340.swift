public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramAccrualRuleVisitData: Hashable, Sendable, JSON.Coded {
        public var taxMode: Square.LoyaltyProgramAccrualRuleVisitData.TaxMode
        public var minimumAmountMoney: Square.Money?

        public init(taxMode: Square.LoyaltyProgramAccrualRuleVisitData.TaxMode, minimumAmountMoney: Square.Money? = nil) {
            self.taxMode = taxMode
            self.minimumAmountMoney = minimumAmountMoney
        }
    }
}

extension Square.LoyaltyProgramAccrualRuleVisitData.TaxMode {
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

extension Square.LoyaltyProgramAccrualRuleVisitData {
    public enum TaxMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beforeTax
        case afterTax
        case other(String)
    }
}

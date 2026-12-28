public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramAccrualRule: Hashable, Sendable, JSON.Coded {
        public var accrualType: Square.LoyaltyProgramAccrualRule.AccrualType
        public var points: Int64?
        public var visitData: Square.LoyaltyProgramAccrualRuleVisitData?
        public var spendData: Square.LoyaltyProgramAccrualRuleSpendData?
        public var itemVariationData: Square.LoyaltyProgramAccrualRuleItemVariationData?
        public var categoryData: Square.LoyaltyProgramAccrualRuleCategoryData?

        public init(
            accrualType: Square.LoyaltyProgramAccrualRule.AccrualType,
            points: Int64? = nil,
            visitData: Square.LoyaltyProgramAccrualRuleVisitData? = nil,
            spendData: Square.LoyaltyProgramAccrualRuleSpendData? = nil,
            itemVariationData: Square.LoyaltyProgramAccrualRuleItemVariationData? = nil,
            categoryData: Square.LoyaltyProgramAccrualRuleCategoryData? = nil
        ) {
            self.accrualType = accrualType
            self.points = points
            self.visitData = visitData
            self.spendData = spendData
            self.itemVariationData = itemVariationData
            self.categoryData = categoryData
        }
    }
}

extension Square.LoyaltyProgramAccrualRule.AccrualType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIT": .visit
            case "SPEND": .spend
            case "ITEM_VARIATION": .itemVariation
            case "CATEGORY": .category
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visit: "VISIT"
        case .spend: "SPEND"
        case .itemVariation: "ITEM_VARIATION"
        case .category: "CATEGORY"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyProgramAccrualRule {
    public enum AccrualType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visit
        case spend
        case itemVariation
        case category
        case other(String)
    }
}

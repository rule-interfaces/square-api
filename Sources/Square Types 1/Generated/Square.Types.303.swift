public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramAccrualRuleItemVariationData: Hashable, Sendable, JSON.Coded {
        public var itemVariationId: String

        public init(itemVariationId: String) {
            self.itemVariationId = itemVariationId
        }
    }
}

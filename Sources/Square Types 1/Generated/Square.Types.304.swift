public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramAccrualRuleCategoryData: Hashable, Sendable, JSON.Coded {
        public var categoryId: String

        public init(categoryId: String) {
            self.categoryId = categoryId
        }
    }
}

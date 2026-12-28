public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLoyaltyPromotionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyPromotions: [Square.LoyaltyPromotion]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, loyaltyPromotions: [Square.LoyaltyPromotion]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.loyaltyPromotions = loyaltyPromotions
            self.cursor = cursor
        }
    }
}

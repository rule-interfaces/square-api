public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLoyaltyPromotionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyPromotion: Square.LoyaltyPromotion?

        public init(errors: [Square.Error]? = nil, loyaltyPromotion: Square.LoyaltyPromotion? = nil) {
            self.errors = errors
            self.loyaltyPromotion = loyaltyPromotion
        }
    }
}

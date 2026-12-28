public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelLoyaltyPromotionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyPromotion: Square.LoyaltyPromotion?

        public init(errors: [Square.Error]? = nil, loyaltyPromotion: Square.LoyaltyPromotion? = nil) {
            self.errors = errors
            self.loyaltyPromotion = loyaltyPromotion
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLoyaltyProgramsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var programs: [Square.LoyaltyProgram]?

        public init(errors: [Square.Error]? = nil, programs: [Square.LoyaltyProgram]? = nil) {
            self.errors = errors
            self.programs = programs
        }
    }
}

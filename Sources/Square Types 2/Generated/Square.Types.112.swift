public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLoyaltyAccountResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyAccount: Square.LoyaltyAccount?

        public init(errors: [Square.Error]? = nil, loyaltyAccount: Square.LoyaltyAccount? = nil) {
            self.errors = errors
            self.loyaltyAccount = loyaltyAccount
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLoyaltyAccountResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyAccount: Square.LoyaltyAccount?

        public init(errors: [Square.Error]? = nil, loyaltyAccount: Square.LoyaltyAccount? = nil) {
            self.errors = errors
            self.loyaltyAccount = loyaltyAccount
        }
    }
}

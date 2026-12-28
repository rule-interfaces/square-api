public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLoyaltyAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var loyaltyAccounts: [Square.LoyaltyAccount]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, loyaltyAccounts: [Square.LoyaltyAccount]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.loyaltyAccounts = loyaltyAccounts
            self.cursor = cursor
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLoyaltyAccountsRequestLoyaltyAccountQuery: Hashable, Sendable, JSON.Coded {
        public var mappings: [Square.LoyaltyAccountMapping]?
        public var customerIds: [String]?

        public init(mappings: [Square.LoyaltyAccountMapping]? = nil, customerIds: [String]? = nil) {
            self.mappings = mappings
            self.customerIds = customerIds
        }
    }
}

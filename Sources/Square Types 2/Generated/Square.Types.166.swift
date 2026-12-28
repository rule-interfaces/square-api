public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPayoutsResponse: Hashable, Sendable, JSON.Coded {
        public var payouts: [Square.Payout]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(payouts: [Square.Payout]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.payouts = payouts
            self.cursor = cursor
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustLoyaltyPointsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var event: Square.LoyaltyEvent?

        public init(errors: [Square.Error]? = nil, event: Square.LoyaltyEvent? = nil) {
            self.errors = errors
            self.event = event
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.LoyaltyEventFilter?

        public init(filter: Square.LoyaltyEventFilter? = nil) {
            self.filter = filter
        }
    }
}

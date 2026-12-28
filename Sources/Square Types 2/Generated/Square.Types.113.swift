public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccumulateLoyaltyPointsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var event: Square.LoyaltyEvent?
        public var events: [Square.LoyaltyEvent]?

        public init(errors: [Square.Error]? = nil, event: Square.LoyaltyEvent? = nil, events: [Square.LoyaltyEvent]? = nil) {
            self.errors = errors
            self.event = event
            self.events = events
        }
    }
}

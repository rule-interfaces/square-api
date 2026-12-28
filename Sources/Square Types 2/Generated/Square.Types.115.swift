public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLoyaltyEventsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var events: [Square.LoyaltyEvent]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, events: [Square.LoyaltyEvent]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.events = events
            self.cursor = cursor
        }
    }
}

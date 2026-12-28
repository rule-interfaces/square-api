public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventFilter: Hashable, Sendable, JSON.Coded {
        public var loyaltyAccountFilter: Square.LoyaltyEventLoyaltyAccountFilter?
        public var typeFilter: Square.LoyaltyEventTypeFilter?
        public var dateTimeFilter: Square.LoyaltyEventDateTimeFilter?
        public var locationFilter: Square.LoyaltyEventLocationFilter?
        public var orderFilter: Square.LoyaltyEventOrderFilter?

        public init(
            loyaltyAccountFilter: Square.LoyaltyEventLoyaltyAccountFilter? = nil,
            typeFilter: Square.LoyaltyEventTypeFilter? = nil,
            dateTimeFilter: Square.LoyaltyEventDateTimeFilter? = nil,
            locationFilter: Square.LoyaltyEventLocationFilter? = nil,
            orderFilter: Square.LoyaltyEventOrderFilter? = nil
        ) {
            self.loyaltyAccountFilter = loyaltyAccountFilter
            self.typeFilter = typeFilter
            self.dateTimeFilter = dateTimeFilter
            self.locationFilter = locationFilter
            self.orderFilter = orderFilter
        }
    }
}

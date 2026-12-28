public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventLocationFilter: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]

        public init(locationIds: [String]) {
            self.locationIds = locationIds
        }
    }
}

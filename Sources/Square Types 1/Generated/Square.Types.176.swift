public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSubscriptionsFilter: Hashable, Sendable, JSON.Coded {
        public var customerIds: [String]?
        public var locationIds: [String]?
        public var sourceNames: [String]?

        public init(customerIds: [String]? = nil, locationIds: [String]? = nil, sourceNames: [String]? = nil) {
            self.customerIds = customerIds
            self.locationIds = locationIds
            self.sourceNames = sourceNames
        }
    }
}

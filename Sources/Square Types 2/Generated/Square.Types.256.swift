public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchEventsFilter: Hashable, Sendable, JSON.Coded {
        public var eventTypes: [String]?
        public var merchantIds: [String]?
        public var locationIds: [String]?
        public var createdAt: Square.TimeRange?

        public init(eventTypes: [String]? = nil, merchantIds: [String]? = nil, locationIds: [String]? = nil, createdAt: Square.TimeRange? = nil) {
            self.eventTypes = eventTypes
            self.merchantIds = merchantIds
            self.locationIds = locationIds
            self.createdAt = createdAt
        }
    }
}

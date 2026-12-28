public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderEntry: Hashable, Sendable, JSON.Coded {
        public var orderId: String?
        public var version: Int64?
        public var locationId: String?

        public init(orderId: String? = nil, version: Int64? = nil, locationId: String? = nil) {
            self.orderId = orderId
            self.version = version
            self.locationId = locationId
        }
    }
}

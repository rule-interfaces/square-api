public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceFilter: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]
        public var customerIds: [String]?

        public init(locationIds: [String], customerIds: [String]? = nil) {
            self.locationIds = locationIds
            self.customerIds = customerIds
        }
    }
}

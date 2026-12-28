public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersCustomerFilter: Hashable, Sendable, JSON.Coded {
        public var customerIds: [String]?

        public init(customerIds: [String]? = nil) {
            self.customerIds = customerIds
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersFilter: Hashable, Sendable, JSON.Coded {
        public var stateFilter: Square.SearchOrdersStateFilter?
        public var dateTimeFilter: Square.SearchOrdersDateTimeFilter?
        public var fulfillmentFilter: Square.SearchOrdersFulfillmentFilter?
        public var sourceFilter: Square.SearchOrdersSourceFilter?
        public var customerFilter: Square.SearchOrdersCustomerFilter?

        public init(
            stateFilter: Square.SearchOrdersStateFilter? = nil,
            dateTimeFilter: Square.SearchOrdersDateTimeFilter? = nil,
            fulfillmentFilter: Square.SearchOrdersFulfillmentFilter? = nil,
            sourceFilter: Square.SearchOrdersSourceFilter? = nil,
            customerFilter: Square.SearchOrdersCustomerFilter? = nil
        ) {
            self.stateFilter = stateFilter
            self.dateTimeFilter = dateTimeFilter
            self.fulfillmentFilter = fulfillmentFilter
            self.sourceFilter = sourceFilter
            self.customerFilter = customerFilter
        }
    }
}

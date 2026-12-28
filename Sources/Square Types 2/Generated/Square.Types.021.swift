public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCashDrawerShiftEventsResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var errors: [Square.Error]?
        public var cashDrawerShiftEvents: [Square.CashDrawerShiftEvent]?

        public init(cursor: String? = nil, errors: [Square.Error]? = nil, cashDrawerShiftEvents: [Square.CashDrawerShiftEvent]? = nil) {
            self.cursor = cursor
            self.errors = errors
            self.cashDrawerShiftEvents = cashDrawerShiftEvents
        }
    }
}

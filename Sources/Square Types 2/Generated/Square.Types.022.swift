public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCashDrawerShiftsResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var errors: [Square.Error]?
        public var cashDrawerShifts: [Square.CashDrawerShiftSummary]?

        public init(cursor: String? = nil, errors: [Square.Error]? = nil, cashDrawerShifts: [Square.CashDrawerShiftSummary]? = nil) {
            self.cursor = cursor
            self.errors = errors
            self.cashDrawerShifts = cashDrawerShifts
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCashDrawerShiftResponse: Hashable, Sendable, JSON.Coded {
        public var cashDrawerShift: Square.CashDrawerShift?
        public var errors: [Square.Error]?

        public init(cashDrawerShift: Square.CashDrawerShift? = nil, errors: [Square.Error]? = nil) {
            self.cashDrawerShift = cashDrawerShift
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHours: Hashable, Sendable, JSON.Coded {
        public var periods: [Square.BusinessHoursPeriod]?

        public init(periods: [Square.BusinessHoursPeriod]? = nil) {
            self.periods = periods
        }
    }
}

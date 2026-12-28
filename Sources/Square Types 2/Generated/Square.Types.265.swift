public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimecardWage: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var hourlyRate: Square.Money?
        public var jobId: String?
        public var tipEligible: Bool?

        public init(title: String? = nil, hourlyRate: Square.Money? = nil, jobId: String? = nil, tipEligible: Bool? = nil) {
            self.title = title
            self.hourlyRate = hourlyRate
            self.jobId = jobId
            self.tipEligible = tipEligible
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobAssignment: Hashable, Sendable, JSON.Coded {
        public var payType: Square.JobAssignment.PayType
        public var jobTitle: String?
        public var hourlyRate: Square.Money?
        public var annualRate: Square.Money?
        public var weeklyHours: Int64?
        public var jobId: String?

        public init(payType: Square.JobAssignment.PayType, jobTitle: String? = nil, hourlyRate: Square.Money? = nil, annualRate: Square.Money? = nil, weeklyHours: Int64? = nil, jobId: String? = nil) {
            self.payType = payType
            self.jobTitle = jobTitle
            self.hourlyRate = hourlyRate
            self.annualRate = annualRate
            self.weeklyHours = weeklyHours
            self.jobId = jobId
        }
    }
}

extension Square.JobAssignment.PayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "HOURLY": .hourly
            case "SALARY": .salary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .hourly: "HOURLY"
        case .salary: "SALARY"
        case .other(let value): value
        }
    }
}

extension Square.JobAssignment {
    public enum PayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case hourly
        case salary
        case other(String)
    }
}

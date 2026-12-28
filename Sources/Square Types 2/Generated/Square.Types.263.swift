public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberWage: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var teamMemberId: String?
        public var title: String?
        public var hourlyRate: Square.Money?
        public var jobId: String?
        public var tipEligible: Bool?

        public init(id: String? = nil, teamMemberId: String? = nil, title: String? = nil, hourlyRate: Square.Money? = nil, jobId: String? = nil, tipEligible: Bool? = nil) {
            self.id = id
            self.teamMemberId = teamMemberId
            self.title = title
            self.hourlyRate = hourlyRate
            self.jobId = jobId
            self.tipEligible = tipEligible
        }
    }
}

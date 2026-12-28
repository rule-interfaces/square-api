public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WageSetting: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String?
        public var jobAssignments: [Square.JobAssignment]?
        public var isOvertimeExempt: Bool?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            teamMemberId: String? = nil,
            jobAssignments: [Square.JobAssignment]? = nil,
            isOvertimeExempt: Bool? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.teamMemberId = teamMemberId
            self.jobAssignments = jobAssignments
            self.isOvertimeExempt = isOvertimeExempt
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

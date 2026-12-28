public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShiftDetails: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String?
        public var locationId: String?
        public var jobId: String?
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?
        public var isDeleted: Bool?
        public var timezone: String?

        public init(
            teamMemberId: String? = nil,
            locationId: String? = nil,
            jobId: String? = nil,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil,
            isDeleted: Bool? = nil,
            timezone: String? = nil
        ) {
            self.teamMemberId = teamMemberId
            self.locationId = locationId
            self.jobId = jobId
            self.startAt = startAt
            self.endAt = endAt
            self.notes = notes
            self.isDeleted = isDeleted
            self.timezone = timezone
        }
    }
}

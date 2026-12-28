public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledShift: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var draftShiftDetails: Square.ScheduledShiftDetails?
        public var publishedShiftDetails: Square.ScheduledShiftDetails?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            draftShiftDetails: Square.ScheduledShiftDetails? = nil,
            publishedShiftDetails: Square.ScheduledShiftDetails? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.draftShiftDetails = draftShiftDetails
            self.publishedShiftDetails = publishedShiftDetails
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startAt = startAt
            self.endAt = endAt
        }
    }
}

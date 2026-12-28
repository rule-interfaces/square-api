public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

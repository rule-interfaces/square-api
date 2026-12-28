public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPaymentTimeline: Hashable, Sendable, JSON.Coded {
        public var authorizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var voidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            authorizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            voidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.authorizedAt = authorizedAt
            self.capturedAt = capturedAt
            self.voidedAt = voidedAt
        }
    }
}

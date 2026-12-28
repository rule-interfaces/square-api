public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccountExpiringPointDeadline: Hashable, Sendable, JSON.Coded {
        public var points: Int64
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(points: Int64, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.points = points
            self.expiresAt = expiresAt
        }
    }
}

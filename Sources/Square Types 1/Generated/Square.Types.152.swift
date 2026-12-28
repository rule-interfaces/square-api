public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccountMapping: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var phoneNumber: String?

        public init(id: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, phoneNumber: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.phoneNumber = phoneNumber
        }
    }
}

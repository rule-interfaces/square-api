public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var isTipEligible: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?

        public init(
            id: String? = nil,
            title: String? = nil,
            isTipEligible: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil
        ) {
            self.id = id
            self.title = title
            self.isTipEligible = isTipEligible
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

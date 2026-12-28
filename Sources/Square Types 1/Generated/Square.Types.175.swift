public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Site: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteTitle: String?
        public var domain: String?
        public var isPublished: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            siteTitle: String? = nil,
            domain: String? = nil,
            isPublished: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.siteTitle = siteTitle
            self.domain = domain
            self.isPublished = isPublished
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

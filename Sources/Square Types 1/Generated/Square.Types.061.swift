public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snippet: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var id: String?
        public var siteId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            content: String,
            id: String? = nil,
            siteId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.content = content
            self.id = id
            self.siteId = siteId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

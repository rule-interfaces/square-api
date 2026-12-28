public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCatalogImageRequest: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCatalogObjectResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var deletedObjectIds: [String]?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(errors: [Square.Error]? = nil, deletedObjectIds: [String]? = nil, deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.errors = errors
            self.deletedObjectIds = deletedObjectIds
            self.deletedAt = deletedAt
        }
    }
}

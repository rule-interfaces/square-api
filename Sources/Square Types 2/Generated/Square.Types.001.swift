public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeTokenResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var errors: [Square.Error]?

        public init(success: Bool? = nil, errors: [Square.Error]? = nil) {
            self.success = success
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveTokenStatusResponse: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientId: String?
        public var merchantId: String?
        public var errors: [Square.Error]?

        public init(scopes: [String]? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, clientId: String? = nil, merchantId: String? = nil, errors: [Square.Error]? = nil) {
            self.scopes = scopes
            self.expiresAt = expiresAt
            self.clientId = clientId
            self.merchantId = merchantId
            self.errors = errors
        }
    }
}

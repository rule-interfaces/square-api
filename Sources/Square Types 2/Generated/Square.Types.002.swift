public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObtainTokenResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var tokenType: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var merchantId: String?
        public var subscriptionId: String?
        public var planId: String?
        public var idToken: String?
        public var refreshToken: String?
        public var shortLived: Bool?
        public var errors: [Square.Error]?
        public var refreshTokenExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessToken: String? = nil,
            tokenType: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            merchantId: String? = nil,
            subscriptionId: String? = nil,
            planId: String? = nil,
            idToken: String? = nil,
            refreshToken: String? = nil,
            shortLived: Bool? = nil,
            errors: [Square.Error]? = nil,
            refreshTokenExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessToken = accessToken
            self.tokenType = tokenType
            self.expiresAt = expiresAt
            self.merchantId = merchantId
            self.subscriptionId = subscriptionId
            self.planId = planId
            self.idToken = idToken
            self.refreshToken = refreshToken
            self.shortLived = shortLived
            self.errors = errors
            self.refreshTokenExpiresAt = refreshTokenExpiresAt
        }
    }
}

extension Square.ObtainTokenResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessToken": accessToken.map { _ in "hidden" } as Any,
                "tokenType": tokenType as Any,
                "expiresAt": expiresAt as Any,
                "merchantId": merchantId as Any,
                "subscriptionId": subscriptionId as Any,
                "planId": planId as Any,
                "idToken": idToken.map { _ in "hidden" } as Any,
                "refreshToken": refreshToken.map { _ in "hidden" } as Any,
                "shortLived": shortLived as Any,
                "errors": errors as Any,
                "refreshTokenExpiresAt": refreshTokenExpiresAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

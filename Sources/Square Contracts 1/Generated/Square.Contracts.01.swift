public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Oauth2.Revoke.Request.Create) async throws(Square.Failure) -> Square.RevokeTokenResponse
        }
    }
}

extension SquareContracts1.Oauth2.Revoke: HTTP.Interface {}

extension SquareContracts1.Oauth2.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/revoke"
        HTTP.Body.json(SquareContracts1.Oauth2.Revoke.Request.Create.self)
    }
}

extension SquareContracts1.Oauth2.Revoke {
    public enum Request {}
}

extension SquareContracts1.Oauth2.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var accessToken: String?
        public var merchantId: String?
        public var revokeOnlyAccessToken: Bool?

        public init(clientId: String? = nil, accessToken: String? = nil, merchantId: String? = nil, revokeOnlyAccessToken: Bool? = nil) {
            self.clientId = clientId
            self.accessToken = accessToken
            self.merchantId = merchantId
            self.revokeOnlyAccessToken = revokeOnlyAccessToken
        }
    }
}

extension SquareContracts1.Oauth2.Revoke.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "accessToken": accessToken.map { _ in "hidden" } as Any,
                "merchantId": merchantId as Any,
                "revokeOnlyAccessToken": revokeOnlyAccessToken as Any,
            ],
            displayStyle: .struct
        )
    }
}

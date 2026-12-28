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
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var status: SquareContracts1.Oauth2.Token.Status { get }
            func create(_ request: SquareContracts1.Oauth2.Token.Request.Create) async throws(Square.Failure) -> Square.ObtainTokenResponse
        }
    }
}

extension SquareContracts1.Oauth2.Token: HTTP.Interface {}

extension SquareContracts1.Oauth2.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/token"
        HTTP.Body.json(SquareContracts1.Oauth2.Token.Request.Create.self)
    }
}

extension SquareContracts1.Oauth2.Token {
    public enum Request {}
}

extension SquareContracts1.Oauth2.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var grantType: String
        public var clientSecret: String?
        public var code: String?
        public var redirectUri: String?
        public var refreshToken: String?
        public var migrationToken: String?
        public var scopes: [String]?
        public var shortLived: Bool?
        public var codeVerifier: String?
        public var useJwt: Bool?

        public init(
            clientId: String,
            grantType: String,
            clientSecret: String? = nil,
            code: String? = nil,
            redirectUri: String? = nil,
            refreshToken: String? = nil,
            migrationToken: String? = nil,
            scopes: [String]? = nil,
            shortLived: Bool? = nil,
            codeVerifier: String? = nil,
            useJwt: Bool? = nil
        ) {
            self.clientId = clientId
            self.grantType = grantType
            self.clientSecret = clientSecret
            self.code = code
            self.redirectUri = redirectUri
            self.refreshToken = refreshToken
            self.migrationToken = migrationToken
            self.scopes = scopes
            self.shortLived = shortLived
            self.codeVerifier = codeVerifier
            self.useJwt = useJwt
        }
    }
}

extension SquareContracts1.Oauth2.Token.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "grantType": grantType as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "code": code.map { _ in "hidden" } as Any,
                "redirectUri": redirectUri as Any,
                "refreshToken": refreshToken.map { _ in "hidden" } as Any,
                "migrationToken": migrationToken.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "shortLived": shortLived as Any,
                "codeVerifier": codeVerifier.map { _ in "hidden" } as Any,
                "useJwt": useJwt as Any,
            ],
            displayStyle: .struct
        )
    }
}

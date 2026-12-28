import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Oauth2 {
    public struct Token: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Oauth2 {
    public var token: Square.Path.Oauth2.Token { .init(contract: contract) }
}

extension Square.Path.Oauth2.Token {
    public func create(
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
    ) async throws(Square.Failure) -> Square.ObtainTokenResponse {
        try await self.contract.oauth2.token.create(
            SquareContracts1.Oauth2.Token.Request.Create(
                clientId: clientId,
                grantType: grantType,
                clientSecret: clientSecret,
                code: code,
                redirectUri: redirectUri,
                refreshToken: refreshToken,
                migrationToken: migrationToken,
                scopes: scopes,
                shortLived: shortLived,
                codeVerifier: codeVerifier,
                useJwt: useJwt
            )
        )
    }
}

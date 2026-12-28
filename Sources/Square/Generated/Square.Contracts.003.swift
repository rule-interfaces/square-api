import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Oauth2 {
    public struct Revoke: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Oauth2 {
    public var revoke: Square.Path.Oauth2.Revoke { .init(contract: contract) }
}

extension Square.Path.Oauth2.Revoke {
    public func create(clientId: String? = nil, accessToken: String? = nil, merchantId: String? = nil, revokeOnlyAccessToken: Bool? = nil) async throws(Square.Failure) -> Square.RevokeTokenResponse {
        try await self.contract.oauth2.revoke.create(
            SquareContracts1.Oauth2.Revoke.Request.Create(clientId: clientId, accessToken: accessToken, merchantId: merchantId, revokeOnlyAccessToken: revokeOnlyAccessToken)
        )
    }
}

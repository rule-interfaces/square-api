import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Oauth2.Token {
    public struct Status: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Oauth2.Token {
    public var status: Square.Path.Oauth2.Token.Status { .init(contract: contract) }
}

extension Square.Path.Oauth2.Token.Status {
    public func create() async throws(Square.Failure) -> Square.RetrieveTokenStatusResponse { try await self.contract.oauth2.token.status.create() }
}

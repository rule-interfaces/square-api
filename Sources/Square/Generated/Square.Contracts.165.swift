import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Sites: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var sites: Square.Path.Sites { .init(contract: contract) }
}

extension Square.Path.Sites {
    public func list() async throws(Square.Failure) -> Square.ListSitesResponse { try await self.contract.sites.list() }
}

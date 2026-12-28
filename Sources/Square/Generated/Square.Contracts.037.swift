import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct Info: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var info: Square.Path.Catalog.Info { .init(contract: contract) }
}

extension Square.Path.Catalog.Info {
    public func get() async throws(Square.Failure) -> Square.CatalogInfoResponse { try await self.contract.catalog.info.get() }
}

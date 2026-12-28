import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct List: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var list: Square.Path.Catalog.List { .init(contract: contract) }
}

extension Square.Path.Catalog.List {
    public func callAsFunction(cursor: String? = nil, types: String? = nil, catalogVersion: Int64? = nil) async throws(Square.Failure) -> Square.ListCatalogResponse {
        try await self.contract.catalog.list(SquareContracts1.Catalog.List.RequestValues.CallAsFunctionQuery(cursor: cursor, types: types, catalogVersion: catalogVersion))
    }
}

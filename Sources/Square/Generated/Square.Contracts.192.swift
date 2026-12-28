import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Vendors {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Vendors {
    public var search: Square.Path.Vendors.Search { .init(contract: contract) }
}

extension Square.Path.Vendors.Search {
    public func create(
        filter: Square.SearchVendorsRequestFilter? = nil,
        sort: Square.SearchVendorsRequestSort? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.SearchVendorsResponse {
        try await self.contract.vendors.search.create(SquareContracts3.Vendors.Search.Request.Create(filter: filter, sort: sort, cursor: cursor))
    }
}

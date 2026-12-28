import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var search: Square.Path.Customers.Search { .init(contract: contract) }
}

extension Square.Path.Customers.Search {
    public func create(cursor: String? = nil, limit: Int64? = nil, query: Square.CustomerQuery? = nil, count: Bool? = nil) async throws(Square.Failure) -> Square.SearchCustomersResponse {
        try await self.contract.customers.search.create(SquareContracts1.Customers.Search.Request.Create(cursor: cursor, limit: limit, query: query, count: count))
    }
}

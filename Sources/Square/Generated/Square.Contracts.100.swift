import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Invoices {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Invoices {
    public var search: Square.Path.Invoices.Search { .init(contract: contract) }
}

extension Square.Path.Invoices.Search {
    public func create(query: Square.InvoiceQuery, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchInvoicesResponse {
        try await self.contract.invoices.search.create(SquareContracts2.Invoices.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}

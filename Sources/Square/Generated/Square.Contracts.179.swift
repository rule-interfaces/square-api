import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals.Checkouts {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals.Checkouts {
    public var search: Square.Path.Terminals.Checkouts.Search { .init(contract: contract) }
}

extension Square.Path.Terminals.Checkouts.Search {
    public func create(query: Square.TerminalCheckoutQuery? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.SearchTerminalCheckoutsResponse {
        try await self.contract.terminals.checkouts.search.create(SquareContracts3.Terminals.Checkouts.Search.Request.Create(query: query, cursor: cursor, limit: limit))
    }
}

import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals.Refunds {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals.Refunds {
    public var search: Square.Path.Terminals.Refunds.Search { .init(contract: contract) }
}

extension Square.Path.Terminals.Refunds.Search {
    public func create(query: Square.TerminalRefundQuery? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.SearchTerminalRefundsResponse {
        try await self.contract.terminals.refunds.search.create(SquareContracts3.Terminals.Refunds.Search.Request.Create(query: query, cursor: cursor, limit: limit))
    }
}

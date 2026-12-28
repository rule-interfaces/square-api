import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals.Actions {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Terminals.Actions {
    public var search: Square.Path.Terminals.Actions.Search { .init(contract: contract) }
}

extension Square.Path.Terminals.Actions.Search {
    public func create(query: Square.TerminalActionQuery? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.SearchTerminalActionsResponse {
        try await self.contract.terminals.actions.search.create(SquareContracts3.Terminals.Actions.Search.Request.Create(query: query, cursor: cursor, limit: limit))
    }
}

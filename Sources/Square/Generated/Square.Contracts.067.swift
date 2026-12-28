import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Events: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var events: Square.Path.Events { .init(contract: contract) }
}

extension Square.Path.Events {
    public func create(cursor: String? = nil, limit: Int64? = nil, query: Square.SearchEventsQuery? = nil) async throws(Square.Failure) -> Square.SearchEventsResponse {
        try await self.contract.events.create(SquareContracts1.Events.Request.Create(cursor: cursor, limit: limit, query: query))
    }
}

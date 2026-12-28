import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Events {
    public struct Types: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Events {
    public var types: Square.Path.Events.Types { .init(contract: contract) }
}

extension Square.Path.Events.Types {
    public func list(apiVersion: String? = nil) async throws(Square.Failure) -> Square.ListEventTypesResponse {
        try await self.contract.events.types.list(SquareContracts1.Events.Types.Request.ListQuery(apiVersion: apiVersion))
    }
}

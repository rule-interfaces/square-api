import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.Events {
    public struct Enable: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Events {
    public var enable: Square.Path.Events.Enable { .init(contract: contract) }
}

extension Square.Path.Events.Enable {
    public func callAsFunction() async throws(Square.Failure) -> Square.EnableEventsResponse { try await self.contract.events.enable() }
}

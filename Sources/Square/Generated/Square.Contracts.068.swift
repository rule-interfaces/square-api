import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.Events {
    public struct Disable: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Events {
    public var disable: Square.Path.Events.Disable { .init(contract: contract) }
}

extension Square.Path.Events.Disable {
    public func callAsFunction() async throws(Square.Failure) -> Square.DisableEventsResponse { try await self.contract.events.disable() }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Loyalty {
    public struct Programs: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty {
    public var programs: Square.Path.Loyalty.Programs { .init(contract: contract) }
}

extension Square.Path.Loyalty.Programs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Square.Failure) -> Square.ListLoyaltyProgramsResponse { try await self.contract.loyalty.programs.list() }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Locations: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var locations: Square.Path.Locations { .init(contract: contract) }
}

extension Square.Path.Locations {
    public func list() async throws(Square.Failure) -> Square.ListLocationsResponse { try await self.contract.locations.list() }

    public func create(location: Square.Location? = nil) async throws(Square.Failure) -> Square.CreateLocationResponse {
        try await self.contract.locations.create(SquareContracts2.Locations.Request.Create(location: location))
    }
}

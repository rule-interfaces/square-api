import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Bookings.Availability {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings.Availability {
    public var search: Square.Path.Bookings.Availability.Search { .init(contract: contract) }
}

extension Square.Path.Bookings.Availability.Search {
    public func create(query: Square.SearchAvailabilityQuery) async throws(Square.Failure) -> Square.SearchAvailabilityResponse {
        try await self.contract.bookings.availability.search.create(SquareContracts1.Bookings.Availability.Search.Request.Create(query: query))
    }
}

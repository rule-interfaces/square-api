public import Square_Types

extension Square.Path.Bookings {
    public struct Availability: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var availability: Square.Path.Bookings.Availability { .init(contract: contract) }
}

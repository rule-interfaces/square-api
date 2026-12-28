public import Square_Types

extension Square.Path.Bookings {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var customAttributes: Square.Path.Bookings.CustomAttributes { .init(contract: contract) }
}

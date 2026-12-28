public import Square_Types

extension Square.Path.Locations {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Locations {
    public var customAttributes: Square.Path.Locations.CustomAttributes { .init(contract: contract) }
}

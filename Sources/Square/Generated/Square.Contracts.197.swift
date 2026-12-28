public import Square_Types

extension Square.Path {
    public struct V1Location: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path {
    public func v1Location(_ locationId: String) -> Square.Path.V1Location { .init(contract: contract, locationId: locationId) }
}

public import Square_Types

extension Square.Path {
    public struct Loyalty: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var loyalty: Square.Path.Loyalty { .init(contract: contract) }
}

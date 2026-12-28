public import Square_Types

extension Square.Path.Loyalty {
    public struct Events: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Loyalty {
    public var events: Square.Path.Loyalty.Events { .init(contract: contract) }
}

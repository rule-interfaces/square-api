public import Square_Types

extension Square.Path.Inventory {
    public struct Counts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var counts: Square.Path.Inventory.Counts { .init(contract: contract) }
}

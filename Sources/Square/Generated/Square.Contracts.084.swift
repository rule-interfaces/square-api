public import Square_Types

extension Square.Path.Inventory {
    public struct Adjustments: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var adjustments: Square.Path.Inventory.Adjustments { .init(contract: contract) }
}

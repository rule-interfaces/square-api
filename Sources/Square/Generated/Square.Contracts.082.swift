public import Square_Types

extension Square.Path.Inventory {
    public struct Adjustment: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var adjustment: Square.Path.Inventory.Adjustment { .init(contract: contract) }
}

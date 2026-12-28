public import Square_Types

extension Square.Path.Inventory {
    public struct PhysicalCount: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var physicalCount: Square.Path.Inventory.PhysicalCount { .init(contract: contract) }
}

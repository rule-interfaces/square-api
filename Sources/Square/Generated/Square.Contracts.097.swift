public import Square_Types

extension Square.Path.Inventory {
    public struct PhysicalCounts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var physicalCounts: Square.Path.Inventory.PhysicalCounts { .init(contract: contract) }
}

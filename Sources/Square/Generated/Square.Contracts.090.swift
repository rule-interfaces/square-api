public import Square_Types

extension Square.Path.Inventory {
    public struct Changes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var changes: Square.Path.Inventory.Changes { .init(contract: contract) }
}

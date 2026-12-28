public import Square_Types

extension Square.Path {
    public struct Inventory: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var inventory: Square.Path.Inventory { .init(contract: contract) }
}

public import Square_Types

extension Square.Path {
    public struct CashDrawers: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var cashDrawers: Square.Path.CashDrawers { .init(contract: contract) }
}

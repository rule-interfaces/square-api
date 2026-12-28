public import Square_Types

extension Square.Path {
    public struct Terminals: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var terminals: Square.Path.Terminals { .init(contract: contract) }
}

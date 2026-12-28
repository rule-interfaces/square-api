public import Square_Types

extension Square.Path {
    public struct Labor: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var labor: Square.Path.Labor { .init(contract: contract) }
}

public import Square_Types

extension Square.Path {
    public struct Catalog: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var catalog: Square.Path.Catalog { .init(contract: contract) }
}

public import Square_Types

extension Square.Path {
    public struct Vendors: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var vendors: Square.Path.Vendors { .init(contract: contract) }
}

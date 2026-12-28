public import Square_Types

extension Square.Path {
    public struct V1: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var v1: Square.Path.V1 { .init(contract: contract) }
}

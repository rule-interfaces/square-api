public import Square_Types

extension Square.Path {
    public struct ApplePay: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var applePay: Square.Path.ApplePay { .init(contract: contract) }
}

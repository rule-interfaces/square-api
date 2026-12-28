public import Square_Types

extension Square.Path {
    public struct Webhooks: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var webhooks: Square.Path.Webhooks { .init(contract: contract) }
}

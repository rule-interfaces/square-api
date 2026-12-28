public import Square_Types

extension Square.Path {
    public struct OnlineCheckout: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var onlineCheckout: Square.Path.OnlineCheckout { .init(contract: contract) }
}

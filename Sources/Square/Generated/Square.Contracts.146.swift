public import Square_Types

extension Square.Path.OnlineCheckout {
    public struct LocationSettings: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.OnlineCheckout {
    public var locationSettings: Square.Path.OnlineCheckout.LocationSettings { .init(contract: contract) }
}

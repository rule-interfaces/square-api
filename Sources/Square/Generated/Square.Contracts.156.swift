public import Square_Types

extension Square.Path.Orders {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders {
    public var customAttributes: Square.Path.Orders.CustomAttributes { .init(contract: contract) }
}

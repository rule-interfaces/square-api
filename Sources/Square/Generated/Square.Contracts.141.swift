public import Square_Types

extension Square.Path.Merchants {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Merchants {
    public var customAttributes: Square.Path.Merchants.CustomAttributes { .init(contract: contract) }
}

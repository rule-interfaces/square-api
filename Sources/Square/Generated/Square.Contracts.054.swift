public import Square_Types

extension Square.Path.Customers {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var customAttributes: Square.Path.Customers.CustomAttributes { .init(contract: contract) }
}

public import Square_Types

extension Square.Path.Customer {
    public struct Groups: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
    }
}

extension Square.Path.Customer {
    public var groups: Square.Path.Customer.Groups { .init(contract: contract, customerId: customerId) }
}
